# Homelab: Linux-ylläpidon harjoitusympäristö

Oma harjoitusympäristö Linux-järjestelmänvalvonnan opetteluun. Tavoitteena on oppia ylläpidon perusasiat käytännössä: palvelimen asennus, turvallinen etäyhteys, varmuuskopiointi ja palautus sekä toistuvien tehtävien automatisointi.

## Ympäristö

| Osa | Kuvaus |
|---|---|
| Isäntäkone | Arch Linux |
| Virtualisointi | KVM / QEMU / libvirt (virt-manager ja virsh) |
| Vieraskone | AlmaLinux 10 (Minimal Install), 2 vCPU, 2 GB RAM, 20 GB levy |
| Verkko | libvirtin oletus-NAT (192.168.122.0/24) |

Valitsin AlmaLinuxin, koska se on RHEL-yhteensopiva ja yleinen yritysympäristöissä.

## Tehty

### 1. Virtuaalikoneen asennus
- KVM/libvirt asennettu ja tarkistettu komennolla `virt-host-validate`
- AlmaLinux asennettu minimal-profiililla, root-tunnus pois käytöstä ja oma käyttäjä wheel-ryhmässä (`sudo`)

### 2. SSH-kovennus
- Avainkirjautuminen (ed25519) käyttöön
- `PasswordAuthentication no`
- `PermitRootLogin no`
- Lopullinen asetus tarkistettu komennolla `sshd -T`, jotta tiedostot (mm. `sshd_config.d`) eivät ylikirjoita muutoksia
- Muutokset testattu uudella yhteydellä ennen vanhan sulkemista, jotta ei lukita itseä ulos

### 3. Snapshotit
- Snapshot puhtaasta, kovennetusta perusasennuksesta ja toimivasta varmuuskopioympäristöstä (`virsh snapshot-create-as`)
- Snapshot ei ole varmuuskopio: se on samalla levyllä VM:n kanssa ja sopii nopeaan palaamiseen kokeilujen jälkeen, ei tietojen suojaamiseen

### 4. Varmuuskopioskripti: `backup.sh`
Bash-skripti, joka:
- pakkaa hakemiston `tar.gz`-arkistoksi, jonka nimessä on aikaleima
- poistaa yli 7 päivää vanhat varmuuskopiot
- pysähtyy virheeseen (`set -euo pipefail`)

Käyttö:

```bash
chmod +x backup.sh
./backup.sh
tar -tzf ~/backups/backup_*.tar.gz   # tarkista arkiston sisältö
```

## Työn alla
- [ ] Palautustesti: varmuuskopion purku ja sisällön tarkistus
- [ ] Ajastus cronilla (`crond`) ja lokitus tiedostoon
- [ ] PostgreSQL: asennus, `pg_dump` ja palautus
- [ ] Kaksi VM:ää ja PostgreSQL-replikointi
- [ ] SSH-kovennuksen automatisointi Ansiblella

## Vianetsintä ja opitut asiat

**VM:llä ei ollut verkkoyhteyttä, vaikka SSH isännältä toimi.**
Tutkin asiaa vaiheittain: VM:n osoite ja reitti olivat kunnossa ja yhdyskäytävä vastasi, joten vika oli isännän puolella. Isännällä oli netti ja `ip_forward = 1`, ja libvirtin NAT-säännöt olivat olemassa, mutta niiden pakettilaskurit olivat nollassa. Syy oli Docker, joka asettaa FORWARD-ketjun oletuskäytännön DROP-tilaan. Ratkaisin ongelman sallimalla `virbr0`-liikenteen `DOCKER-USER`-ketjussa.

**`tar: command not found`**
Minimal-asennus ei sisällä kaikkia tuttuja työkaluja. Asensin tarvittavat paketit (`tar`, `gzip`, `cronie`) komennolla `dnf`.

**Skriptin syntaksivirheet**
Lainausmerkit ja `$`/`%`-merkit menivät sekaisin kirjoittaessa. Opin käyttämään `bash -n` -syntaksitarkistusta ja `cat -n` -komentoa rivinumeroiden näkemiseen. Pidemmät skriptit kirjoitan jatkossa omalla koneella ja kopioin ne palvelimelle.

## Tavoite
Syventää osaamista erityisesti RHEL-pohjaisissa ympäristöissä, tietokantojen varmistuksessa ja palautuksessa sekä automaatiossa.
