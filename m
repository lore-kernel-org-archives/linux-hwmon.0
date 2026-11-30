Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068089;
	b=BEsssx8CVNf+YjMShENQrOlQc9qMzs6Tf/THF3VAl1ehsx9rCcMXOtKiOuQHZ1B1DEcz
	 RasMTEXCSmfYZg5/wNH8mj8uWZ2FJdfira2v3vRyNS4zr3PuJbCSuz7nyrrnjjKubROHm
	 SxSRg4s5uUHNIrmw50c0g/RJhBWq4+WlKTJ6I0iScqzC0m9M6JXeCJTUxaFs4jfLIQm48
	 IeX+teoHyDq9L4rW/+Eb3XcFHvjpBagEAmMmjJCZ8WcsGQu3h3DhG6JOBqKUDHdp1EP/d
	 IEAFrEJYVAmuLc2UQfLZMguRf5GSMfF3DfUgxOxt/YcotETS8Y0kMqY1OPSsKQyLElA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068089;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=r/q82OeeRx9u80cdNSxmJX68BcsN/i+TZdh+5QNzUPM=;
	b=PwP+japRsFzPz4zkkikRPNI+tyHp2mdapqQ7dtN4UHE2lxhnq27hW+LePU+wWK6/KlPE
	 6KEEVxH6s4PHHK5NFETT4fkekkXs+44blR4DTSV/lhDYaY1bC5BjplOpLd+lQqalYKf7A
	 CmsMvGQMpglhSNl0nBv+KJcALAB/UYWqNq/5OfZ8j3tbqEgI0uc6x9wTpjKW9iBu+pvQT
	 RNv2SQj6AD/mlEmunjBL22uiLVCajYBR96IUkWHb1EdlTOEdWERgkitRbNHLyG4RVXb7Y
	 i4+ZA1XFT4t/9Yn1qSsV1UVtfmXkn2rMzigfKdPFTSKnnTXcmmFpyWMcs7ZV6DWhEFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=G9mccVYY;
	arc=none smtp.remote-ip=35.89.44.35
Received: from omta36.uswest2.a.cloudfilter.net (omta36.uswest2.a.cloudfilter.net [35.89.44.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3684606A320
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 19:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3684606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=G9mccVYY
Received: from eig-obgw-6001b.ext.cloudfilter.net ([10.0.30.143])
	by cmsmtp with ESMTPS
	id Y6UxxRod7RiNxY7M8xLm39; Mon, 30 Nov 2026 19:48:08 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id Y7M0xNWr2dRrRY7M0xT6Rm; Mon, 30 Nov 2026 19:48:00 +0000
X-Authority-Analysis: v=2.4 cv=LOhmQIW9 c=1 sm=1 tr=0 ts=6b0dd2f7
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=1XWaLZrsAAAA:8 a=RUN-njbpRCDHTIQ3prQA:9 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=r/q82OeeRx9u80cdNSxmJX68BcsN/i+TZdh+5QNzUPM=; b=G9mccVYY28f+
	rjG/i0TtW2fnVKKuPY1Lr69sE1UqG9YnNSetFAZmz9Ry634rNR1zZnU3XR+qdHBMGsTS7LUx4MLYx
	1aRVaPtCkbzeT76LannyOU3974xEET2e5vaYZroRPnyXJf1AiZANiVsuNzXXkpdI3kMuribwRyMA3
	PcCkipo2ormqZ2Zzs5RxnFQzMmHMvnIOv3YMCd6nIggpox7UQ4wZI5AQx/SeNfem3wNjcdn/i96p+
	BXj19YPg5cvm7EYcIXVCtWreZ9+7BSx6AiR3bvFZiFWh1EdXtWb4vQVkdJ0FVnRLfqyhls0RFfWGt
	wObK6pcg5pECMMb0prdh9A==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:45688 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <linux@roeck-us.net>)
	id 1xY7M0-000000043x8-0Cev;
	Tue, 01 Dec 2026 01:18:00 +0530
Date: Mon, 30 Nov 2026 11:47:59 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: John den Heijer <jdenheijer74@gmail.com>
Cc: linux-hwmon@vger.kernel.org, eugene.shalygin@gmail.com
Subject: Re: [RFC PATCH v3 0/3] hwmon: asus-ec-sensors: MAXIMUS XI HERO Fan
 Extension Card
Message-ID: <56acc3ad-cb8d-4661-b90c-75b3a279d24a@roeck-us.net>
References: <20261128200952.2935-1-jdenheijer74@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261128200952.2935-1-jdenheijer74@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xY7M0-000000043x8-0Cev
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:45688
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 2
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfHWLYS+LClFHJd9MTkaaj8cNpz0XuvULqWxAz98KfWXk8ps6XDePjNCHnfXEK41NcUIfR5zbTtW32rxfAd5+jbldxEIoJBF5zApRKr0lK2TR4eXxlSax
 EJ7trgxGrmpQumxa3gG4hg0gAW1zqXpdNL6Dq+kApPx2ao+rgOx7FSNJM5ZxD7ElX6XzQ9O06wKcb+r7wBof2JVVR/fGACE3cfZ8OjKyJOfyKbxdHK3IVKz1

Hi,

On Sat, Nov 28, 2026 at 09:09:49PM +0100, John den Heijer wrote:
> This is a request for design and safety feedback, not a request to merge
> the series as-is. It adds opt-in monitoring of the three fan tachometers
> and three thermistors on an ASUS Fan Extension Card attached to a ROG
> MAXIMUS XI HERO (non-WiFi), BIOS 2004.
>=20
> The pinned base is Guenter Roeck's hwmon-next at
> 8d0f79f49fb10c9f07fee6720551113272a1812b. It already contains the
> MAXIMUS IX EXTREME selector-based extension fan path and EC 00:60..62
> temperature descriptors, but does not select these sensors on XI HERO.
>=20
> The BIOS 2004 image (SHA-256
> 034e6c688ca41cf448745398ce3ccfa184dfae217287ee7b72039498ff5aa812)
> provides the following property and transaction evidence:
>=20
>   EXT_FAN1/2/3: properties 0x060400e2/e3/e4; write EC 00:43 with
>   selector 0x0a/0x0b/0x0c, then read high/low RPM bytes at 00:57/58.
>   The getter checks EC 00:d4 on every call and performs first-use or
>   lost-latch read-modify-writes d4 |=3D 0x80 and 89 |=3D 0x07.
>=20
>   EXT_Sensor1/2/3: properties 0x06030032/34/36; after a firmware card
>   property check, write EC 00:68 =3D 0x07 immediately before each read
>   of 00:60/61/62. The exact meaning of 0x68 is not established.
>=20
> BIOS 2203 has the same relevant fan mapping and getter control flow.
> The BIOS presence property, IsEXTFanCardExist (0x06060050), reads the
> EXTFanCard UEFI/Setup variable; we have not established a reliable live
> electrical card-presence signal. Accordingly, the XI HERO extension
> sensors remain disabled by default and are enabled only by an explicit
> module parameter on the exact non-WiFi DMI name. The WiFi entry is not
> changed. With the option enabled, the first read of any hwmon input may
> trigger a full refresh and the extension setup writes, even if the user
> did not request an EXT_* attribute.
>=20
> Patch 1 changes generic EC/selector error propagation so a failed block
> read cannot publish a partial sensor cache. This affects failure paths
> on all supported boards, not only XI HERO. Patches 2 and 3 add the board
> opt-in, RPM path and thermistor path. Patch 2 currently relies on the
> restore/error path introduced by patch 1; we would rebase or reshape the
> series if the generic change should be reviewed separately.
>=20
> The new transactions use the driver's configured ACPI EC mutex, normally
> \AMW0.ASMX on XI HERO. They do not add PWM, fan-control, NCT, direct
> EC-port or WMI accesses. They do write the EC bank selector, the BIOS
> observed d4/89 setup registers, the fan selector and 0x68. We do not
> claim that these writes are harmless when the optional card is absent.
>=20
> A different, locally maintained asus-ec-sensors module for Unraid 7.4.1
> / 6.18.64-Unraid has returned all six channels on a physical XI HERO
> with the card installed, including after one reboot. The binaries and
> some error/selector handling differ; that test is not a runtime test of
> this upstream RFC. All three v2 increments compiled with W=3D1 on both
> x86_64 and i386. For v3 we fault-injected the actual initialization
> helper on a host with memory-backed EC stubs. After a lost latch, v2
> skipped the retry when either the read or write at 0x89 failed; v3
> repeated both setup writes. The driver object compiled with W=3D1 and
> no warnings after each v3 patch on x86_64 and i386 with GCC 15.2.0.
> On x86_64 the v3 module also linked with W=3D1 against a freshly built
> vmlinux; modpost completed without diagnostics. We have not run v3 on
> hardware.
>=20
> Questions for maintainers:
>=20
> 1. Is a default-off, exact-DMI opt-in acceptable when firmware exposes
>    only a Setup-variable-backed card property, or is another presence
>    mechanism required before these EC writes can be accepted?
> 2. Should the driver preserve the BIOS first-use d4/89 writes even when
>    d4 bit 7 is already set? We have not isolated their necessity and do
>    not want to replace a working BIOS sequence with an untested shortcut.
> 3. Is reproducing the BIOS's 68=3D07 write before every thermistor read an
>    acceptable basis while its bit semantics remain unknown? A separate
>    BIOS Extension control initialization path also writes 68=3D07.
> 4. Would you prefer patch 1 as a separate bugfix before the board support,
>    and what fault-path regression evidence would be useful?
> 5. Is the separate non-WiFi board profile and module parameter an
>    appropriate interface, or should the board/card policy be expressed
>    differently?
>=20
> Changes since v2:
> - Add Fixes tags for the original block-read and selector error paths.
> - Clear the cached initialization flag before attempting either setup
>   write, so a partial recovery can be retried.
> - Document enable_ext_fan and explain the BIOS cutoff of 165 RPM.
> - Keep the thermistor patch functionally unchanged.
>=20
> v2: https://lore.kernel.org/linux-hwmon/20261128191225.2990-1-jdenheijer7=
4@gmail.com/
>=20
> John den Heijer (3):
>   hwmon: (asus-ec-sensors) propagate EC read and selector errors
>   hwmon: (asus-ec-sensors) add opt-in MAXIMUS XI HERO EXT fan RPM
>   hwmon: (asus-ec-sensors) add MAXIMUS XI HERO EXT thermistors
>=20
>  Documentation/hwmon/asus_ec_sensors.rst |   7 ++
>  drivers/hwmon/asus-ec-sensors.c         | 142 +++++++++++++++++++++---
>  2 files changed, 131 insertions(+), 18 deletions(-)
>=20

I asked Sashiko to do a design review on this series. Results are below.
This is experimental functionality; it looks valuable to me, but take it
with a grain of salt.

Guenter

---
Findings:
  Critical: 0  High: 0  Medium: 0  Low: 1

  --- Patch [1] hwmon: (asus-ec-sensors) propagate EC read and selector err=
ors ---
  [Low] hwmon: (asus-ec-sensors) invalid SHA daa4896813b2 in Fixes trailer


Design Assessment (experimental): much_better_alternative
    Problem: In the ASUS EC hardware monitoring driver (drivers/hwmon/asus-=
ec-sensors.c), asus_ec_block_read() ignores return codes from individual EC=
 register reads, selector register reads/writes, and intermediate bank swit=
ches, overwriting its return status with the final bank restoration result.=
 Consequently, when an EC read, selector access, or bank switch fails while=
 the final bank switch succeeds, update_ec_sensors() treats the block read =
as successful and updates cached sensor readings from a partially populated=
 or stale buffer. Additionally, the driver lacks support for reading the th=
ree fan tachometer inputs and three thermistor inputs of the optional ASUS =
Fan Extension Card on the ROG MAXIMUS XI HERO (non-WiFi) motherboard, where=
 firmware requires specific EC register initialization before reading fan c=
hannels (which report values below 165 RPM as zero) and a preparatory EC wr=
ite before reading each thermistor register (which reports unconnected or i=
nvalid probes as values below -50 C), and where card presence cannot be rel=
iably auto-detected at runtime.
- [IMPORTANT | better_alternative] Patch 3: `asus_ec_block_read()` hardcode=
s a board-specific `!bank && register_index(ec->registers[ireg]) >=3D 0x60 =
&& register_index(ec->registers[ireg]) <=3D 0x62` check in the inner regist=
er read loop to issue `ec_write(0x68, 0x07)`, instead of driving preparator=
y register writes from sensor or board metadata.
    Request: Encode per-register preparatory write requirements or extensio=
n-sensor descriptors in the sensor/board metadata (or sensor_address) rathe=
r than hardcoding bank 0 and register range 0x60..0x62 inside asus_ec_block=
_read().
    Anchor (baseline_file drivers/hwmon/asus-ec-sensors.c:1254-1262): for (=
i =3D 0; i < ec->nr_sensors; ++i) {
		si =3D get_sensor_info(ec, i);
		for (j =3D 0; j < si->addr.components.size; ++j, ++register_idx) {
			ec->registers[register_idx] =3D
				(si->addr.components.select << 16) +
				(si->addr.components.bank << 8) +
				si->addr.components.index + j;
		}
	}
- [IMPORTANT | implementation_idiom] Patch 3: Patch 3 adds a special-case `=
value < -50` check in `asus_ec_hwmon_read()` for `ec_sensor_temp_sensor_ext=
ra_1..3`, duplicating the existing `environment_temp_sensors` and `is_blank=
_temperature_value()` mechanism immediately below it (which already include=
s `SENSOR_TEMP_SENSOR_EXTRA_1..3` and checks `temperature_blank_values[]`).
    Request: Use the existing `environment_temp_sensors` and `is_blank_temp=
erature_value()` mechanism (adding the specific blank value to `temperature=
_blank_values[]` if BIOS 2004 reports a value other than -62, -60, or -40) =
instead of adding a parallel `value < -50` branch in `asus_ec_hwmon_read()`.
    Anchor (baseline_file drivers/hwmon/asus-ec-sensors.c:217-225): static =
const s32 temperature_blank_values[] =3D {-62, -60, -40};

static const s32 environment_temp_sensors =3D
	SENSOR_TEMP_T_SENSOR | SENSOR_TEMP_T_SENSOR_ALT1 |
	SENSOR_TEMP_WATER_IN | SENSOR_TEMP_WATER_OUT |
	SENSOR_TEMP_WATER_BLOCK_IN | SENSOR_TEMP_WATER_BLOCK_OUT |
	SENSOR_TEMP_T_SENSOR_2 | SENSOR_TEMP_SENSOR_EXTRA_1 |
	SENSOR_TEMP_SENSOR_EXTRA_2 | SENSOR_TEMP_SENSOR_EXTRA_3;
    Anchor (commit c5ec607bb2165): The MAXIMUS IX EXTREME supports three ad=
ditional thermistor inputs,
EXT_Sensor1-3, located on the optional ASUS fan extension card. The
EC reports them at bank 0, registers 0x60-0x62, as signed degrees
Celsius, with -60 when no probe is connected (already handled as a
blank value).
- [IMPORTANT | interface] Patch 3: Patch 3 labels `ec_sensor_temp_sensor_ex=
tra_1..3` as `"EXT_Sensor1..3"` in `sensors_family_intel_300`, whereas the =
driver defines those enum entries and labels the exact same Fan Extension C=
ard thermistors at bank 0 registers `0x60..0x62` in `sensors_family_intel_2=
00` (commit `c5ec607bb2165`) and `sensors_family_amd_500` as `"Extra_1..3"`.
    Request: Use the established labels "Extra_1", "Extra_2", and "Extra_3"=
 for `ec_sensor_temp_sensor_extra_1..3` to match `sensors_family_intel_200`=
 and `sensors_family_amd_500`, and update `Documentation/hwmon/asus_ec_sens=
ors.rst` (and `MODULE_PARM_DESC`) so users know `enable_ext_fan` also enabl=
es the extension card's thermistor inputs and preparatory EC writes.
    Anchor (baseline_file drivers/hwmon/asus-ec-sensors.c:169-174): /* "Ext=
ra_1" temperature sensor reading [=E2=84=83] */
	ec_sensor_temp_sensor_extra_1,
	/* "Extra_2" temperature sensor reading [=E2=84=83] */
	ec_sensor_temp_sensor_extra_2,
	/* "Extra_3" temperature sensor reading [=E2=84=83] */
	ec_sensor_temp_sensor_extra_3,
    Anchor (baseline_file drivers/hwmon/asus-ec-sensors.c:387-392): [ec_sen=
sor_temp_sensor_extra_1] =3D
		EC_SENSOR("Extra_1", hwmon_temp, 1, 0x00, 0x60),
	[ec_sensor_temp_sensor_extra_2] =3D
		EC_SENSOR("Extra_2", hwmon_temp, 1, 0x00, 0x61),
	[ec_sensor_temp_sensor_extra_3] =3D
		EC_SENSOR("Extra_3", hwmon_temp, 1, 0x00, 0x62),
- [MINOR | convention] Patch 2: In `sensors_family_intel_300`, `ec_sensor_f=
an_ext_1..3` (bank `0x00`, index `0x57`) are placed after registers `0x0060=
=2E.0x0062` and `0x00b0..0x00bc`, violating the driver's documented require=
ment (`drivers/hwmon/asus-ec-sensors.c:243-245`, commit `0bf08f9e358d3`) th=
at `sensors_family_*` arrays be sorted by `((bank << 8) + index)`.
    Request: Place ec_sensor_fan_ext_1, ec_sensor_fan_ext_2, and ec_sensor_=
fan_ext_3 (bank 0x00, index 0x57) in ascending ((bank << 8) + index) order =
in sensors_family_intel_300=E2=80=94right after ec_sensor_temp_vrm (0x00, 0=
x3e) and before ec_sensor_temp_sensor_extra_1 (0x00, 0x60) and ec_sensor_fa=
n_cpu_opt (0x00, 0xb0).
    Anchor (baseline_file drivers/hwmon/asus-ec-sensors.c:243-245): All the=
 known sensors for ASUS EC controllers. These arrays have to be sorted
 * by the full ((bank << 8) + index) register index (see asus_ec_block_read=
() as
 * to why).
    Anchor (commit 0bf08f9e358d3): The arrays have to be sorted by the sens=
or register bank and index
because this is what the sensor reading function expects. So sort them
and leave a comment for future contributors.
- [MINOR | evidence] Patch 3: Patch 3 does not document what raw EC value i=
s returned when an extension thermistor probe is disconnected on ROG MAXIMU=
S XI HERO, or why a `< -50` threshold is needed instead of the existing sen=
tinel values in `temperature_blank_values[]` (`-62`, `-60`, `-40`).
    Request: Document the actual raw EC register value(s) returned on ROG M=
AXIMUS XI HERO when an extension thermistor probe is disconnected, and expl=
ain why a `< -50` threshold is used instead of matching the specific sentin=
el value in `temperature_blank_values[]`.
    Anchor (commit 71a6c1950fa57): When there is no physical sensor connect=
ed to the motherboard
socket,reading EC register returns one of the special values
(-62, -60, -40). Test for them  and return -ENODATA to hwmon.

Inline Review:
--- Patch [1]: hwmon: (asus-ec-sensors) propagate EC read and selector erro=
rs ---
commit a5a88f040065c7f33c954cdeea9eec14ea124d1e
Author: John den Heijer <jdenheijer74@gmail.com>

> hwmon: (asus-ec-sensors) propagate EC read and selector errors
>
> On an EC or selector failure, asus_ec_block_read() can continue with a
> partial buffer. A successful final bank restore then reports success,
> so update_ec_sensors() publishes stale bytes.
>
> Propagate the first error. Attempt selector restoration in its bank,
> then restore the original bank. A failed restore also rejects the
> update. This changes the failure path for all supported boards.
>
> Fixes: d0ddfd241e57 ("hwmon: (asus-ec-sensors) add driver for ASUS EC")
> Fixes: daa4896813b2 ("hwmon: (asus-ec-sensors) add fan extension card fan=
s for MAXIMUS IX EXTREME")
> Signed-off-by: John den Heijer <jdenheijer74@gmail.com>
> Signed-off-by: Guenter Roeck <groeck@google.com>

[Severity: Low]
The second Fixes: trailer cites daa4896813b2, which does not exist in the
repository history.  Should this reference a88044f4bf74 ("hwmon:
(asus-ec-sensors) add fan extension card fans for MAXIMUS IX EXTREME")
instead?

Tokens: 4383691 in / 63370 out / 3365139 cached
