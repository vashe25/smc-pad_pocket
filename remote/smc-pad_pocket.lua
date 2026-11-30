function remote_init(manufacturer, model)

    local items = {
        {name="Keyboard", input="keyboard"},
        {name="Bank Selector", input="value", output="value", min=1, max=7},
    }

    remote.define_items(items)

    local inputs = {
        {pattern="<100x>? yy zz", name="Keyboard", port=2},
    }

    remote.define_auto_inputs(inputs)

end

local BANK_SYSEX = {
    [1] = "F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 00 7C 01 F7",
    [2] = "F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 01 7A 01 F7",
    [3] = "F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 02 78 01 F7",
    [4] = "F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 03 76 01 F7",
    [5] = "F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 04 74 01 F7",
    [6] = "F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 05 72 01 F7",
    [7] = "F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 06 70 01 F7"
}

local BANK_SELECTOR_ITEM = 2
local pending_bank = nil
local last_requested_bank = nil


function remote_set_state(changed_items)
    for _, item_index in ipairs(changed_items) do
        if item_index == BANK_SELECTOR_ITEM then
            local value = remote.get_item_value(item_index)
            -- Queue SysEx only when bank changes
            if value ~= last_requested_bank then
                pending_bank = value
                last_requested_bank = value
            end
        end
    end
end


function remote_deliver_midi(maxbytes, port)

    -- Private Port is output port 1
    if port ~= 1 then
        return {}
    end

    if pending_bank == nil then
        return {}
    end

    local message = BANK_SYSEX[pending_bank]

    if message == nil then
        pending_bank = nil
        return {}
    end

    -- Each SysEx message is 21 bytes
    if maxbytes ~= nil and maxbytes < 21 then
        return {}
    end

    pending_bank = nil

    return {
        remote.make_midi(message)
    }
end


function remote_probe(manufacturer, model, prober)

    local results = {}

    -- SMC-PAD Pocket SysEx identification request
    local request = {
        remote.make_midi(
            "F0 00 32 45 00 00 00 40 7F F7"
        )
    }

    -- Expected device response
    local response = "F0 00 32 45 58 01 00 40 29 4D 06 35 01 15 08 11 10 50 5E 0D 5B 56 0C 5D 2F 30 60 50 01 00 00 00 00 00 00 00 00 00 20 28 F7"

    local found = false

    -- Try each available MIDI OUT port
    for out_index = 1, prober.out_ports do

        -- Send identification request
        prober.midi_send_function(out_index, request)

        -- Wait for device response
        prober.wait_function(50)

        -- Check available MIDI IN ports
        for in_index = 1, prober.in_ports do

            local events =
                prober.midi_receive_function(in_index)

            -- Look for the SMC-PAD Pocket response
            for _, event in ipairs(events) do

                if remote.match_midi(response, event) then

                    -- Found the device
                    --
                    -- Assumption:
                    -- Private and Master input ports are
                    -- adjacent in the MIDI port enumeration.
                    --
                    -- Codec input order:
                    -- 1 = Master Port
                    -- 2 = Private Port

                    local result = {
                        in_ports = {
                            in_index + 1,
                            in_index
                        },

                        out_ports = {
                            out_index + 1
                        }
                    }

                    table.insert(results, result)

                    found = true
                    break
                end
            end

            if found then
                break
            end
        end

        if found then
            break
        end
    end

    return results
end
