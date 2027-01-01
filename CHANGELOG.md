# Changelog

## 1.1.0 (2027-01-01)

- The touchpad's companion "... Mouse" device (ASUS, Elan I2C touchpads) is switched too.
- Bluetooth LE mice are detected (they arrive through uhid), and mice are re-checked every 3 seconds so one that wakes or reconnects still turns the touchpad off.
- `make install` for any distro; version file for KennyDE Preferences > About.
