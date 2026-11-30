# M-Vave SMC-PAD Pocket Remote Codec for Reason
![status](https://img.shields.io/badge/status-stable-brightgreen)
![reason-remote_codec](https://img.shields.io/badge/reason-remote_codec-yellow)
![lua](https://img.shields.io/badge/lua-5.0-blue)

<div align="center">
    <img src="./img/smc-pad_pocket.png">
</div>

A custom Remote codec for the **M-Vave SMC-PAD Pocket** MIDI controller, designed for seamless integration with Reason.

The codec provides custom pad mappings for several Reason devices, including Redrum, Matrix, and Mixer 14:2. It also allows you to switch between seven pad banks using Reason's Remote Variations feature.

**Links:** [M-Vave SMC-PAD Pocket](https://www.m-vave.com/product?id=smc-pad-pocket) · [Reason Studios](https://www.reasonstudios.com/) · [Reason Remote Documentation](https://developer.reasonstudios.com/downloads/other-products)

## Installation

#### macOS
Run the installation script from the project directory:
```shell
sudo ./install_macos.sh
```
#### Windows
Run the appropriate installation script:
```shell
install_windows.bat
```
For Windows XP, use:
```shell
install_windows_xp.bat
```

### Setup in Reason

1. Connect your SMC-PAD Pocket to your computer.
2. Open Reason and go to **Preferences → Control Surfaces**.
3. Click **Auto-detect Surfaces**.
4. Make sure the detected MIDI input and output ports match the configuration shown in the screenshot below.

![settings](./img/settings.png)

## Pad Mapping

All pad mappings are designed for **Factory Preset 1** and **Bank 1** on the SMC-PAD Pocket.

### Switching Between Pad Banks

This is the main reason I created this Remote codec.

You can switch between seven pad banks using Reason's global Remote Variations feature (also known as [Keyboard Shortcut Variations](https://docs.reasonstudios.com/reason14/key-commands#1042652)). This makes it possible to access different sets of pad mappings without changing presets on the controller itself.

Use the following keyboard shortcuts:


|macOS|Windows|SMC-PAD Pocket|
|:--|:--|:--:|
| ⌘ + ⌥ + 1 | Ctrl + Alt + 1 | Bank 1 |
| ⌘ + ⌥ + 2 | Ctrl + Alt + 2 | Bank 2 |
| ⌘ + ⌥ + 3 | Ctrl + Alt + 3 | Bank 3 |
| ⌘ + ⌥ + 4 | Ctrl + Alt + 4 | Bank 4 |
| ⌘ + ⌥ + 5 | Ctrl + Alt + 5 | Bank 5 |
| ⌘ + ⌥ + 6 | Ctrl + Alt + 6 | Bank 6 |
| ⌘ + ⌥ + 7 | Ctrl + Alt + 7 | Bank 7 |


### Redrum

![redrum](./img/redrum.png)

Each drum pad toggles the corresponding step in Redrum's step sequencer.
The Bank, Pattern, and Channel selectors still need to be operated with the mouse.
Despite this limitation, the SMC-PAD Pocket makes programming drum patterns quick and intuitive.

### Matrix

![matrix](./img/matrix.png)

The Matrix mapping follows the layout of the Matrix device itself, making it easy to remember and use.

<table>
    <thead>
        <tr>
            <th colspan=4>Matrix</th>
        </tr>
    </thead>
    <tbody>
        <tr>
            <td>Pad 13 — Pattern Enable</td>
            <td>Pad 14</td>
            <td>Pad 15</td>
            <td>Pad 16 — Run</td>
        </tr>
        <tr>
            <td>Pad 9 — Pattern 1</td>
            <td>Pad 10 — Pattern 2</td>
            <td>Pad 11 — Pattern 3</td>
            <td>Pad 12 — Pattern 4</td>
        </tr>
        <tr>
            <td>Pad 5 — Pattern 5</td>
            <td>Pad 6 — Pattern 6</td>
            <td>Pad 7 — Pattern 7</td>
            <td>Pad 8 — Pattern 8</td>
        </tr>
        <tr>
            <td>Pad 1 — Bank A</td>
            <td>Pad 2 — Bank B</td>
            <td>Pad 3 — Bank C</td>
            <td>Pad 4 — Bank D</td>
        </tr>
    </tbody>
</table>

### Mixer 14:2

![mixer](./img/mixer.png)

A straightforward mapping: each of the 14 pads toggles the mute state of its corresponding mixer channel.


## Extras

#### SysEx Messages for Switching Pad Banks

The following SysEx messages are used to switch between the seven pad banks:
```
F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 00 7C 01 F7
F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 01 7A 01 F7
F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 02 78 01 F7
F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 03 76 01 F7
F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 04 74 01 F7
F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 05 72 01 F7
F0 00 32 09 49 00 00 40 02 70 16 00 00 10 00 00 00 06 70 01 F7
```
#### Generating SysEx Messages Programmatically

The following JavaScript function demonstrates how to calculate the changing values in these messages:
```javascript
// Example:
function setBank(output, bank) {
    if (!Number.isInteger(bank) || bank < 1 || bank > 7) {
        throw new Error("Bank must be between 1 and 7");
    }

    const bb = bank - 1;
    const cc = 0x7C - (2 * bb);

    const message = [
        0xF0,
        0x00, 0x32,
        0x09, 0x49,
        0x00, 0x00, 0x40, 0x02, 0x70,
        0x16, 0x00, 0x00, 0x10, 0x00,
        0x00, 0x00,
        bb,
        cc,
        0x01,
        0xF7
    ];

    output.send(message);
}

// Switch to Bank 5
setBank(smc, 5);
```

## Support the Project
If you find this project useful, consider giving the repository a ⭐ on GitHub. It helps motivate me to keep improving and creating more projects!

You can also reach out or say thanks:
[Facebook](https://www.facebook.com/vashe25/) · [Soundcloud](https://soundcloud.com/ekzitplanet) · [Telegram](https://t.me/vashe) · [WhatsApp](https://wa.me/66630859464)

Licence: [MIT](./license)