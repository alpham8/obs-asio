# obs-asio ![](https://img.shields.io/github/downloads/alpham8/obs-asio/total?cacheSeconds=2678400) [![Plugin Build](https://github.com/alpham8/obs-asio/actions/workflows/main.yml/badge.svg)](https://github.com/alpham8/obs-asio/actions/workflows/main.yml)
![](/images/obs_icon_very_small.png)  ![](/images/TECH_ASIOsmall.png)

## ASIO plugin for OBS-Studio ##

**Authors** : Andersama (lead) <anderson.john.alexander(a)gmail.com> and pkv <pkv.stream(a)gmail.com>

## Maintenance ##

This fork is maintained by [alpham8](https://github.com/alpham8), as the
[original repository](https://github.com/Andersama/obs-asio) is no longer actively maintained. Many thanks to
Andersama and pkv for creating the plugin.

The focus is on stability and on compatibility with current OBS Studio versions, not on new features: the
plugin already covers everything I need. It is used and tested with a Focusrite Scarlett 4i4 (3rd Gen), whose
ASIO driver runs in non-exclusive mode, so the interface stays available to other applications while OBS Studio
captures it.

**OBS Studio 33.1 and later ship native ASIO support:** an ASIO source with channel selection and an ASIO
output for monitoring, written by pkv ([obs-studio PR #12733](https://github.com/obsproject/obs-studio/pull/12733)).
It became possible after Steinberg made the
[ASIO SDK available under the GPLv3](https://www.steinberg.net/developers/asiosdk-open/) in October 2025. If you
use OBS Studio 33.1 or newer, try the built-in source first. This plugin remains available for OBS Studio 28 to
33.0 and for existing setups.

Changes compared to the original 3.2.1 release:

* The source recovers automatically after an ASIO driver reset, e.g. when the interface is unplugged and
  plugged in again. Previously it stayed silent
  ([#172](https://github.com/Andersama/obs-asio/issues/172)), and OBS Studio could freeze
  ([#169](https://github.com/Andersama/obs-asio/issues/169)).
* The Windows package follows the
  [plugin location introduced with OBS Studio 33](https://obsproject.com/kb/legacy-plugin-locations)
  (see below).

Linux support is planned. ASIO itself is a Windows-only driver standard, so on Linux the plugin will need a
different audio backend.

### Credits ###

This fork collects work from the community around the original project. Thank you to:

* Vern Graner ([ACA-Tech](https://github.com/ACA-Tech)) for keeping the source subscribed across transient
  device stops ([Andersama/obs-asio#173](https://github.com/Andersama/obs-asio/pull/173)).
* Akira Sawada ([aklaswad](https://github.com/aklaswad)) for updating the GitHub Actions to version 4 in
  [his fork](https://github.com/aklaswad/obs-asio), which also covers
  [Andersama/obs-asio#155](https://github.com/Andersama/obs-asio/pull/155).
* [MichaelW1980](https://github.com/MichaelW1980), whose [fork](https://github.com/MichaelW1980/obs-asio)
  packages the plugin for both the legacy and the OBS Studio 33 plugin layout and shaped the combined bundle
  used here.

Also reviewed: [Lucy-Isabelle](https://github.com/Lucy-Isabelle)'s
[#144](https://github.com/Andersama/obs-asio/pull/144), which is not needed with OBS Studio 32 and 33, and the
build system updates by [radishsprouts](https://github.com/radishsprouts/obs-asio) and
[Sefni](https://github.com/Andersama/obs-asio/pull/170), which are planned for a later release.

The plugin is built on [JUCE](https://juce.com/), using
[Andersama's JUCE fork](https://github.com/Andersama/JUCE/tree/open_asio_juce) with its GPL-compatible
[openAsio SDK](https://github.com/Andersama/JUCE/tree/open_asio_juce/modules/juce_audio_devices/openasio_sdk).

## What is ASIO ? ##
Audio Stream Input/Output (ASIO) is a computer sound card driver protocol for digital audio specified by Steinberg, providing a low-latency and high fidelity interface between a software application and a computer's sound card. Whereas Microsoft's DirectSound is commonly used as an intermediary signal path for non-professional users, ASIO allows musicians and sound engineers to access external hardware directly. (From [ASIO Wikipedia article](https://en.wikipedia.org/wiki/Audio_Stream_Input/Output) ).

## This plugin ##
* We developed a plugin for [OBS Studio](https://obsproject.com/) which is a leading open-source streaming and compositing software.
* It allows capture of ASIO sound devices, which are often professional or semi-professional grade hardware for studio or home-studio use. * The plugin is designed for Windows and has been tested on Windows 10 and 11 x64.    
* There are several versions, we'll only be releasing the most stable so far. All code will still be available on their corresponding branches.   
  * The JUCE and Bassasio plugin have the most functionalities; they allow multi-device as well as multi-client operation.    
  * The 2 Portaudio plugins have multi-client but not multi-device capability.
  * The portaudio plugin v2 differs from portaudio plugin v1 in allowing sources with different devices although only one device is active.    
  * The RtAudio based plugin is the most basic one and is not released.     
* Multi-device capability means several asio devices can be used at the same time with OBS Studio. Most applications written with ASIO support including DAW's are limited to one device.
* Multi-client capability means OBS can create several asio sources with different channel selections from the same device.    

## Installation and Usage ##

The Windows package is a plugin bundle for `C:\ProgramData\obs-studio\plugins`, the location OBS Studio 33
expects. Plugins in the old `C:\Program Files\obs-studio\obs-plugins\64bit` location are marked as *Legacy* by
OBS Studio 33 and are no longer loaded from OBS Studio 34 on (see
[Legacy Plugin Developer Info](https://obsproject.com/kb/legacy-plugin-developer-info)).

* **Installer:** installs to `C:\ProgramData\obs-studio\plugins\obs-asio` and removes old copies from the
  OBS Studio program folder.
* **ZIP:** extract it into `C:\ProgramData\obs-studio\plugins`, so that `obs-asio\obs-asio.dll` and
  `obs-asio\data` exist. Delete an older `obs-asio.dll` from `C:\Program Files\obs-studio\obs-plugins\64bit`.
* **Portable OBS Studio 33+:** extract the ZIP into the `plugins` folder of the portable installation.

The same bundle works with OBS Studio 28 to 32: it also contains `obs-asio\bin\64bit\obs-asio.dll`, which is
where these versions look. OBS Studio 33 loads `obs-asio\obs-asio.dll` and skips the second copy.

[Check the wiki](https://github.com/Andersama/obs-asio/wiki) for usage.
## How to compile and install the plugin ##

[Check the wiki](https://github.com/Andersama/obs-asio/wiki)
