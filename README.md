# Homelab: Linux-ylläpidon harjoitusympäristö

Oma harjoitusympäristö Linux-järjestelmän opetteluun. Tavoitteena on oppia ylläpidon perusasiat käytännössä: palvelimen asennus, turvallinen etäyhteys, varmuuskopiointi ja palautus sekä toistuvien tehtävien automatisointi.

## Ympäristö

| Osa | Kuvaus |
|---|---|
| Isäntäkone | Arch Linux |
| Virtualisointi | KVM / QEMU / libvirt (virt-manager ja virsh) |
| Virtuaalikone | AlmaLinux 10 (Minimal Install), 2 vCPU, 2 GB RAM, 20 GB levy |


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
### 5. PostgreSQL: varmuuskopio ja palautus
- PostgreSQL 16 asennettu AlmaLinux-VM:lle (`dnf`, `postgresql-setup --initdb`, `systemctl`)
- Luotu testitietokanta `testdb` ja taulu `asiakkaat`
- Varmuuskopio `pg_dump`-komennolla
- **Palautustesti:** tietokanta tuhottu (`DROP DATABASE`), luotu uudelleen ja palautettu dumpista. Sisältö tarkistettu `SELECT`-kyselyllä.
- Skripti: [`postgres/pg_backup.sh`](postgres/pg_backup.sh) (aikaleimattu dump, yli 7 päivää vanhat poistetaan)

## Työn alla
- [ ] PostgreSQL: asennus, `pg_dump` ja palautus
- [ ] Kaksi VM:ää ja PostgreSQL-replikointi
- [ ] SSH-kovennuksen automatisointi Ansiblella

## Selvitetyt viat

**VM:llä ei ollut verkkoyhteyttä, vaikka SSH isännältä toimi.**
Tutkin asiaa vaiheittain: VM:n osoite ja reitti olivat kunnossa ja yhdyskäytävä vastasi, joten vika oli isännän puolella. Isännällä oli netti ja `ip_forward = 1`, ja libvirtin NAT-säännöt olivat olemassa, mutta niiden pakettilaskurit olivat nollassa. Syy oli Docker, joka asettaa FORWARD-ketjun oletuskäytännön DROP-tilaan. Ratkaisin ongelman sallimalla `virbr0`-liikenteen `DOCKER-USER`-ketjussa.

**`tar: command not found`**
Minimal-asennus ei sisällä kaikkia tuttuja työkaluja. Asensin tarvittavat paketit (`tar`, `gzip`, `cronie`) komennolla `dnf`.

## Tavoite
Harjoitus.
