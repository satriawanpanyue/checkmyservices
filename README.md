# checkmyservices

Config-driven Linux service monitor. Add services to `services.conf`, run the script.

## Usage

    ```bash
    $ ./checkmyservices
    ```

## Configuration

    ```bash
    # services.conf
    nginx
    ssh
    ufw
    ```

Lines starting with `#` are ignored.

## Output

```bash
$ ./checkmyservices
  --------------------------------
  #         Service       Status
  --------------------------------
  Service:  nginx         inactive
  Service:  ssh           active
  Service:  ufw           active
  Service:  fail2ban      inactive
```

## Log

Events written to `logs/watchdog.log` with timestamps. Auto-trimmed to 500 lines.
