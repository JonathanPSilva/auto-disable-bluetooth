# auto-disable-bluetooth
Just a Simple Auto Disable Bluetooth for every Linux Distro

Bluetooth will automaticaly be disabled if "No devices connected for ${TIMEOUT}s. Disabling Bluetooth."

Required bluetoothctl

---


Clone this repo and then

```shell
sudo mv auto-disable-bluetooth.sh /usr/local/bin/
```

```shell
sudo chmod +x /usr/local/bin/auto-disable-bluetooth.sh
```

```shell
sudo mv auto-disable-bluetooth.service /etc/systemd/system/auto-disable-bluetooth.service
```

```shell
sudo systemctl daemon-reload
sudo systemctl enable --now /etc/systemd/system/auto-disable-bluetooth.service
sudo systemctl status auto-disable-bluetooth.service
```