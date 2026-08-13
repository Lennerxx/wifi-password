# Wi-fi password script 

A small bash utility that displays the password of your Wi-Fi connection using NetworkManager.

## Requeriments 
* Linux
* Bash
* nmcli
* NetworkManager

## Usage

**Clone the repository:**

```
git clone https://github.com/Lennerxx/wifi-password.git
```
**Go to the folder on your computer**:

```
cd wifi-password
```

**Execute the script file:**

```
./wifi.sh
```

## Limitations
* Only works with NetworkManager
* User needs permissions to read connection secrets
* Designed for Wi-Fi connections using a stored PSK

## License

MIT