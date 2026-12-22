# MEGA Cloud for LG webOS TV (unofficial)

This tiny webOS app opens `https://mega.nz/` in the TV's built-in web runtime.
It is a launcher, not a native MEGA client; it does not bundle MEGA software,
store account credentials, or implement file encryption and transfers.

## Build

Run `./build-ipk.sh`. The script creates `dist/com.shweta85069.mega_1.0.0_all.ipk`
and rejects a package that is 5 MiB or larger. The app itself stores no files.

## Install

Use the webOS TV SDK's `ares-install` with the IPK and your configured TV device,
or install it through the method appropriate for your rooted TV. For example:

```sh
ares-install -d <configured-device-name> dist/com.shweta85069.mega_1.0.0_all.ipk
```

The TV's browser cache is managed by webOS and MEGA's website. This package
cannot cap that cache or guarantee that the website's data plus browser cache
stays below 5 MiB. MEGA's website may also be too demanding or incompatible
with some older webOS browser versions; test on the target TV before relying
on it.
