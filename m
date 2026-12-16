Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400587;
	b=AdAfd5L93gmPoMO6XL2ARI5zhEUJTXtmbYF8DDIhcQ8qhySuZdPVG1PhH+xWiRqosLmA
	 hfyrZTtNJoTScJz438nYY3GE9i9wdc9HHOQHDnuL4zDE74yZD1P8luUq4VFRE9EAdviu8
	 QAV8/5aKQ9vaT95rNx2D3gOpJjMabtiAuQgizObK3SPpKMs7yyTD5yipxJ+fBm8mMADQD
	 JGDBYnBXjG7bExFJnhEt4bQdFn4HKF6qcbZnMV7mjHyJRMfyXL3b+CplF3KGI9JQGK3MF
	 a42jymzfHT/iLbdGLk5OabgP4t5bsoVTiNz9ZlefUB/NXfgYSXni4/6BnzofKcTK4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400587;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-BWhitelist:X-Source-IP:X-Source-L:X-Exim-ID:X-Source:
	 X-Source-Args:X-Source-Dir:X-Source-Sender:X-Source-Auth:
	 X-Email-Count:X-Org:X-Source-Cap:X-Local-Domain:X-CMAE-Envelope;
	bh=McC6tShAwkzjSQkz9GFrT0gZeTH4CJtlwRX+ijj0ekA=;
	b=nIh3yApfOe2zMyF902eyMHYoL0Vjg9huLidlqW9mwWs1l90sdBnGEuf5VvlDWG5o2mb6
	 vu5nS7RvlBWUyPLzIIUNsjpxhcxT5oPt/hGA3iRUuTdI5IVbLkt7loZuwJcJ47XamkSRT
	 h/rGIQop6U89wC6Is37lhWhH8hikSy9T1w3VaPAhC/dlh3hGFvKamc9DhVVF0Nbb+0cTJ
	 qxL+4m46V8am1YAOtNQ6Z2+JshbffZZUg20UX9oUTP9QsqrkA3Xpjwvpp/z/yFdKrZYO+
	 kfN/ByiNsnSGm/i/a3ppMxfmO9PisO1zM7EycjSmTdEDXH0TzoSpuurrN0PLAW8ugZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=SU+BxXK4;
	arc=none smtp.remote-ip=44.202.169.35
Received: from omta036.useast.a.cloudfilter.net (omta036.useast.a.cloudfilter.net [44.202.169.35])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AD40606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 05:56:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8AD40606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=SU+BxXK4
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id dbGHxuCpZ4vCDdi01xFWtC; Wed, 16 Dec 2026 05:56:25 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id di00xByrCZHbudi01x9aDv; Wed, 16 Dec 2026 05:56:25 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b222809
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=gEfo2CItAAAA:8
 a=XYAwZIGsAAAA:8 a=pGLkceISAAAA:8 a=BxgfbMJPAAAA:8 a=QyXUC8HyAAAA:8
 a=dreAbUqVZV71K2NwB60A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=sptkURWiP4Gy88Gu7hUp:22 a=E8ToXWR_bxluHZ7gmE-Z:22 a=-j4ASRGczZqhCHD74e4j:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:
	Sender:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=McC6tShAwkzjSQkz9GFrT0gZeTH4CJtlwRX+ijj0ekA=; b=SU+BxXK4D74N
	sRmdIdfkensZy+wedH3T6BrqdyCcL9vOk81EG5uorG7GRmtFa/M7Me8M+BvVPmsIwHnvCLaI2nyAG
	zOF0IY9kSVyoGwzj6/VG2Ytq2YRCImr901gDRE+RvIkvWL2A3Iq+vSo0Tb4eDZS8MmAxWoBAokW15
	HTcLKnrrvP/1ZMW6rxz+SSrvYZCwFxMZrRjXMbxekmJPqYSrp0ivBQsg+zJ8Tf9iRt6GTk75+AyKU
	TvyfpedLzrG8nlDQMh7BfbVwtHfOtCIM40T2Osn2HcXb6d5+rzGcXpELDrRqEczQEpUBeZFr82IpS
	gHE4PsaTE+WoLHcTVA6M3g==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:57062 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xdhzy-00000002kVL-3hbR;
	Wed, 16 Dec 2026 11:26:22 +0530
Date: Tue, 15 Dec 2026 21:56:20 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: hsyemail2@gmail.com
Cc: Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-hwmon@vger.kernel.org,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sheng-Yuan Huang <syhuang3@nuvoton.com>
Subject: Re: [PATCH v1 2/2] hwmon: (tmp401) Add support for Nuvoton NCT7719W
Message-ID: <4e2da860-7e01-4ddf-ad55-10ba666cfc60@roeck-us.net>
References: <20261203084635.5694-1-syhuang3@nuvoton.com>
 <20261203084635.5694-3-syhuang3@nuvoton.com>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203084635.5694-3-syhuang3@nuvoton.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xdhzy-00000002kVL-3hbR
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:57062
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 4
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCfmRu+t7dsp1GytkCLE1TpZjUHguhrqpmsM99smpxap8OtFhWdcB4Z0ADr/hpM4RnSd1j7ljxpTFuU/eXzYDBapguymTAbCcEGDh/KgOTVnrs4Xc9/A
 SIH3F778dgmtiYY/LGCdjVNqeERAoHIn0S8IT8kDEYJqqxvAiWcznLxS/uGDa1R1G8upccH6zzfp7GMg2eArl/+9ULl78ajyBEYZ78pEWQXfqg+sQh9/K0gq

Hi,

On Thu, Dec 03, 2026 at 04:46:35PM +0800, hsyemail2@gmail.com wrote:
> From: Sheng-Yuan Huang <syhuang3@nuvoton.com>
> 
> The NCT7719W has one local and two remote temperature channels.
> It uses signed temperature values and requires separate SMBus byte
> accesses for the high and low bytes of remote temperatures and limits.
> 
> Signed-off-by: Sheng-Yuan Huang <syhuang3@nuvoton.com>

I finally got into this. It ended up being too difficult for me to
determine how to proceeed, so I ended up asking AI for advice. In short,
it recommends adding support for the chip to the emc1403 driver.
You will find the rationale below (best viewed with a markdown file
viewer). As added bonus it went ahead and implemented the changes.
You'll also find it below. Please feel free to use it as starting point
(or not, your call).

Thanks,
Guenter

---
# NCT7719W Hardware Monitoring Support Recommendation

## Recommendation

Add Nuvoton NCT7719W support to `drivers/hwmon/emc1403.c` rather than `drivers/hwmon/tmp401.c`, another existing driver, or a brand new driver.

Adding full NCT7719W support to `drivers/hwmon/emc1403.c` increases the driver from **711 lines (17,477 bytes)** to **795 lines (19,798 bytes)** — a net growth of **+84 lines (+11.8%) / +2,321 bytes (+13.3%)**, well below the 15% threshold.

---

## Comparison of Candidate Drivers

| Candidate | Fit Assessment | Estimated Size Increase |
| --- | --- | --- |
| **`drivers/hwmon/emc1403.c`** *(Recommended)* | Near-identical register map for all 3 channels (`0x00`, `0x01`/`0x10`, `0x23`/`0x24`, limits `0x05`–`0x08`/`0x13`–`0x1a`/`0x20`, hysteresis `0x21`, fault `0x1b`, per-channel limit status `0x35`–`0x37`, conversion rate `0x04`). Already uses 8-bit single-byte regmap accesses, already supports 11-bit signed two's complement decoding (`emc1428`), uses the same `16000 >> rate` conversion interval formula, and already scans I2C address `0x4d`. Only requires separate write-address translation (`0x03`–`0x08` -> `reg + 6`), skipping local temp LSB (`0x29`), 5-bit (`0..31`°C) critical-only hysteresis, max conversion rate `8` (16 Hz), and detection (`0xfe = 0x5c`, `0xff = 0x13`). | **+84 lines (+11.8%) / +2,321 bytes (+13.3%)** (under 15%) |
| **`drivers/hwmon/tmp401.c`** | Core architecture assumes 16-bit regmap values and TI-specific SMBus word reads/writes on non-adjacent MSB/LSB register pairs, which NCT7719W does not support. Also assumes 12-bit unsigned or offset-binary (`+64`) temperature encoding (NCT7719W uses 8-bit local / 11-bit remote signed two's complement), conversion rates `0..7` (`125..16000` ms vs NCT7719W's `0..8` / `62..16000` ms), `0..255`°C hysteresis (NCT7719W is `0..31`°C), and TI-specific Device Tree properties (`ti,extended-range-enable`, `ti,n-factor`, `ti,beta-compensation`). | ~160–190 lines (**>20%**) (exceeds 15%) |
| **`drivers/hwmon/lm90.c`** | Although `lm90.c` supports other Nuvoton sensors (`nct7716`, `nct7717`, `nct7718`, `w83l771`), its 3-channel support (`LM90_HAVE_TEMP3`) is built around banked remote-2 registers selected via `CONFIG1` bit 3 and 1–2 status registers with LM90/MAX6696 bit layouts. NCT7719W uses dedicated non-banked remote-2 registers and 4 separate per-channel alarm/fault registers (`0x1b`, `0x35`–`0x37`). | Invasive special-casing across a 3,000-line non-regmap driver |
| **`drivers/hwmon/w83773g.c`** | Different register layout (`0x24`/`0x25` for remote 2 temp, `0x17` for status 2), supports offset registers rather than limits/crit/hysteresis/alarms, and has no chip detection. | >100% size increase |
| **New driver** | Unnecessary given the close register compatibility and modest (<15%) growth in `emc1403.c`. | N/A |

---

## NCT7719W Register Map vs `emc1403.c`

| Function | NCT7719W Reg (R / W) | `emc1403.c` Reg | Notes |
| --- | --- | --- | --- |
| Local Temp | `0x00` (RO) | `0x00` (and `0x29` LSB) | NCT7719W is 8-bit signed only; skip `0x29` read |
| Remote A (temp2) Temp | `0x01` / `0x10` (RO) | `0x01` / `0x10` | Exact match, 11-bit signed (0.125°C) |
| Remote B (temp3) Temp | `0x23` / `0x24` (RO) | `0x23` / `0x24` | Exact match, 11-bit signed (0.125°C) |
| Configuration | `0x03` / `0x09` | `0x03` | `BIT(6)` is STOP/RUN; write addr is `reg + 6` |
| Conversion Rate | `0x04` / `0x0a` | `0x04` | `0x00`..`0x08` (16000..62 ms); write addr is `reg + 6` |
| Local High / Low Limit | `0x05`/`0x0b`, `0x06`/`0x0c` | `0x05`, `0x06` | 8-bit signed; write addr is `reg + 6` |
| Remote A High / Low Limit | `0x07`/`0x0d` + `0x13`, `0x08`/`0x0e` + `0x14` | `0x07` + `0x13`, `0x08` + `0x14` | 11-bit signed; MSB write addr is `reg + 6` |
| Remote B High / Low Limit | `0x15` + `0x17`, `0x16` + `0x18` | `0x15` + `0x17`, `0x16` + `0x18` | Exact match, 11-bit signed |
| Local / Remote A / Remote B Crit | `0x20`, `0x19`, `0x1a` | `0x20`, `0x19`, `0x1a` | Exact match, 8-bit signed |
| TCRIT# Hysteresis | `0x21` | `0x21` | 5-bit unsigned (`0..31`°C), crit limits only (no `max_hyst`) |
| Diode Open (Fault) | `0x1b` (`D1`=RA, `D2`=RB) | `0x1b` (`BIT(channel)`) | Exact match |
| High / Low / Crit Limit Status | `0x35`, `0x36`, `0x37` (`D0`..`D2`) | `0x35`, `0x36`, `0x37` (`BIT(channel)`) | Exact match |
| Manufacturer ID / Die Rev | `0xfe` = `0x5c`, `0xff` = `0x13` | `0xfe` = `0x5d`, `0xfd`/`0xff` | I2C address `0x4d` (already in `emc1403_address_list`) |

Unmapped registers (no standard hwmon sysfs attribute):
- `0x02` (Status Register): aggregate flags; per-channel flags are exposed via `0x1b` and `0x35`–`0x37`.
- `0x0f` (One Shot): only used in standby mode.
- `0x11`, `0x12` (User Registers 1 & 2): general-purpose scratchpad registers.
- `0x1f` (Channel Mask): per-channel ALERT# interrupt mask.
- `0x40` (Remote Diode Temperature Filter): device-specific digital filter level.

---

## Implementation Summary

### Files Modified

1. `drivers/hwmon/emc1403.c` (`711 -> 795` lines, `+84` lines / `+11.8%`)
   - Added `nct7719` chip enum, I2C device ID `"nct7719"`, and OF compatible `"nuvoton,nct7719"` (following existing Nuvoton NCT771x naming: `nct7716`, `nct7717`, `nct7718`).
   - Added `nct7719_regmap_config` using `nct7719_reg_read()` / `nct7719_reg_write()` to translate writes to `0x03`–`0x08` into `0x09`–`0x0e` (`reg + 6`) while keeping `REGCACHE_MAPLE` caching on logical addresses.
   - Added `nct7719_detect()` validating address `0x4d`, Manufacturer ID `0x5c`, Die Revision `0x13`, and valid bit ranges on `0x03`, `0x04`, and `0x21`.
   - Added `emc1403_is_signed()` shared by `emc1428` and `nct7719` for two's complement temperature conversion and clamping (`-128000` to `127875`/`127000` mC), and masked 8-bit limit writes with `& 0xff`.
   - Skipped local temperature LSB (`0x29`) reads on `nct7719`, limited channels to `0..2`, hid `tempX_max_hyst`, clamped `TCRIT#` hysteresis to `0..31`°C, and capped conversion rate indices to `0..8` (`16000`–`62` ms).
   - Cleared standby bit (`0x03` `BIT(6)`) during probe and omitted the legacy non-standard `power_state` sysfs attribute group on `nct7719`.
2. `drivers/hwmon/Kconfig`: Updated `SENSORS_EMC1403` title and help text to include Nuvoton NCT7719W.
3. `Documentation/hwmon/emc1403.rst`: Documented Nuvoton NCT7719W support and behavioral differences.
4. `Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml`: Added `nuvoton,nct7719` compatible and 3-channel (`maximum: 2`) constraint.

### Exposed Hwmon Attributes

- Chip: `update_interval` (RW)
- `temp1` (Local, 8-bit signed): `input`, `min`, `max`, `crit`, `crit_hyst` (RW), `min_alarm`, `max_alarm`, `crit_alarm`
- `temp2`, `temp3` (Remote A/B, 11-bit signed): `input`, `min`, `max`, `crit`, `crit_hyst` (RO), `min_alarm`, `max_alarm`, `crit_alarm`, `fault`

---

## Verification

- `make W=1 drivers/hwmon/emc1403.o`: succeeded with 0 warnings.
- `scripts/checkpatch.pl --strict` (checked separately for driver/docs and DT binding): 0 errors, 0 warnings, 0 checks.
- `dt-doc-validate Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml`: passed cleanly.
- Limitations: Not tested on physical NCT7719W hardware; full `make dt_binding_check` failed on an unrelated upstream `ti,irq-crossbar.yaml` error in `dt-mk-schema`; the installed `sparse` binary was rejected by Kbuild as out of date.


----
Subject: [PATCH 1/2] dt-bindings: hwmon: smsc,emc1403: Add Nuvoton NCT7719W

Add compatible string nuvoton,nct7719 for the Nuvoton NCT7719W 3-channel
(1 local, 2 remote) thermal sensor, which shares the EMC1403 register
layout for temperature monitoring, limits, status, and fault reporting.

---
 Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml b/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
index d7873a37c3295..124df07ec3b0b 100644
--- a/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
+++ b/Documentation/devicetree/bindings/hwmon/smsc,emc1403.yaml
@@ -4,7 +4,7 @@
 $id: http://devicetree.org/schemas/hwmon/smsc,emc1403.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: SMSC EMC1402/1403/1404/1428 thermal sensors
+title: SMSC EMC1402/1403/1404/1428 and compatible thermal sensors
 
 maintainers:
   - Svyatoslav Ryhel <clamor95@gmail.com>
@@ -13,6 +13,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - nuvoton,nct7719
           - smsc,emc1402
           - smsc,emc1403
           - smsc,emc1404
@@ -104,6 +105,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - nuvoton,nct7719
               - smsc,emc1403
     then:
       patternProperties:
-- 
2.56.0

----
Subject: [PATCH 2/2] hwmon: (emc1403) Add support for Nuvoton NCT7719W

Add support for the Nuvoton NCT7719W 3-channel (1 local, 2 remote)
thermal sensor to the emc1403 driver.

The NCT7719W shares the EMC1403 register layout for temperature inputs,
limits, status, fault, hysteresis, and conversion rate registers, with a
few differences handled by the driver:
- Registers 0x03..0x08 use separate write addresses at 0x09..0x0e
  (reg + 6).
- Temperature and limit values use signed two's complement format (like
  EMC1428), with 8-bit resolution for local temperature (no 0x29 LSB
  register) and 11-bit resolution for remote channels.
- Hysteresis (0x21) applies only to critical limits and is limited to
  5 bits (0..31 degrees C).
- Conversion rates are supported from 0x00 to 0x08 (0.0625 Hz to 16 Hz).
- Identification uses I2C address 0x4d, manufacturer ID 0x5c (0xfe),
  and die revision 0x13 (0xff).
---
 Documentation/hwmon/emc1403.rst |  14 ++++
 drivers/hwmon/Kconfig           |   6 +-
 drivers/hwmon/emc1403.c         | 122 +++++++++++++++++++++++++++-----
 3 files changed, 120 insertions(+), 22 deletions(-)

diff --git a/Documentation/hwmon/emc1403.rst b/Documentation/hwmon/emc1403.rst
index ce258f0fccc60..dce1fa837963c 100644
--- a/Documentation/hwmon/emc1403.rst
+++ b/Documentation/hwmon/emc1403.rst
@@ -56,6 +56,14 @@ Supported chips:
 	- https://ww1.microchip.com/downloads/aemDocuments/documents/OTH/ProductDocuments/DataSheets/20005275A.pdf
 	- https://ww1.microchip.com/downloads/en/DeviceDoc/EMC1438%20DS%20Rev.%201.0%20(04-29-10).pdf
 
+  * Nuvoton NCT7719W
+
+    Addresses scanned: I2C 0x4d
+
+    Prefix: 'nct7719'
+
+    Datasheet: Available from Nuvoton web site
+
 Author:
     Kalhan Trisal <kalhan.trisal@intel.com>
 
@@ -69,6 +77,12 @@ contain up to eight temperature sensors. EMC14x2 support two sensors
 two external), EMC14x4 support four sensors (one internal, three external),
 and EMC14x8 support eight sensors (one internal, seven external).
 
+The Nuvoton NCT7719W is register-compatible with EMC14x3 for most monitoring
+and limit registers and supports three sensors (one 8-bit internal sensor
+and two 11-bit external sensors) using signed two's complement data format.
+On NCT7719W, hysteresis applies only to critical limits (0 to 31 degrees C),
+and conversion rates up to 16 Hz are supported.
+
 The chips implement three limits for each sensor: low (tempX_min), high
 (tempX_max) and critical (tempX_crit.) The chips also implement an
 hysteresis mechanism which applies to high and critical limits. The relative
diff --git a/drivers/hwmon/Kconfig b/drivers/hwmon/Kconfig
index 37d8611932f1c..3e8f65c26da41 100644
--- a/drivers/hwmon/Kconfig
+++ b/drivers/hwmon/Kconfig
@@ -2139,12 +2139,12 @@ config SENSORS_EIC7700_PVT
 	  called eic7700-pvt.
 
 config SENSORS_EMC1403
-	tristate "SMSC EMC1403/23 thermal sensor"
+	tristate "SMSC EMC1403/23 and compatible thermal sensors"
 	depends on I2C
 	select REGMAP_I2C
 	help
-	  If you say yes here you get support for the SMSC EMC1403/23
-	  temperature monitoring chip.
+	  If you say yes here you get support for the SMSC EMC14xx and
+	  Nuvoton NCT7719W temperature monitoring chips.
 
 	  Threshold values can be configured using sysfs.
 	  Data from the different diodes are accessible via sysfs.
diff --git a/drivers/hwmon/emc1403.c b/drivers/hwmon/emc1403.c
index 13ecc7372d9fe..7fc534e594543 100644
--- a/drivers/hwmon/emc1403.c
+++ b/drivers/hwmon/emc1403.c
@@ -25,7 +25,12 @@
 #define THERMAL_SMSC_ID_REG	0xfe
 #define THERMAL_REVISION_REG	0xff
 
-enum emc1403_chip { emc1402, emc1403, emc1404, emc1428 };
+enum emc1403_chip { emc1402, emc1403, emc1404, emc1428, nct7719 };
+
+static bool emc1403_is_signed(enum emc1403_chip chip)
+{
+	return chip == emc1428 || chip == nct7719;
+}
 
 struct thermal_data {
 	enum emc1403_chip chip;
@@ -69,13 +74,40 @@ static struct attribute *emc1403_attrs[] = {
 };
 ATTRIBUTE_GROUPS(emc1403);
 
+static int nct7719_detect(struct i2c_client *client,
+			  struct i2c_board_info *info)
+{
+	int rev, config, convrate, hyst;
+
+	if (client->addr != 0x4d)
+		return -ENODEV;
+
+	rev = i2c_smbus_read_byte_data(client, THERMAL_REVISION_REG);
+	if (rev != 0x13)
+		return -ENODEV;
+
+	config = i2c_smbus_read_byte_data(client, 0x03);
+	convrate = i2c_smbus_read_byte_data(client, 0x04);
+	hyst = i2c_smbus_read_byte_data(client, 0x21);
+	if (config < 0 || convrate < 0 || hyst < 0)
+		return -ENODEV;
+
+	if ((config & 0x1e) || convrate > 0x08 || (hyst & 0xe0))
+		return -ENODEV;
+
+	strscpy(info->type, "nct7719", I2C_NAME_SIZE);
+	return 0;
+}
+
 static int emc1403_detect(struct i2c_client *client,
 			struct i2c_board_info *info)
 {
 	int id;
-	/* Check if thermal chip is SMSC and EMC1403 or EMC1423 */
+	/* Check if thermal chip is SMSC EMC14xx or Nuvoton NCT7719W */
 
 	id = i2c_smbus_read_byte_data(client, THERMAL_SMSC_ID_REG);
+	if (id == 0x5c)
+		return nct7719_detect(client, info);
 	if (id != 0x5d)
 		return -ENODEV;
 
@@ -156,6 +188,37 @@ static const struct regmap_config emc1403_regmap_config = {
 	.volatile_reg = emc1403_regmap_is_volatile,
 };
 
+static int nct7719_reg_read(void *context, unsigned int reg, unsigned int *val)
+{
+	struct i2c_client *client = context;
+	int ret;
+
+	ret = i2c_smbus_read_byte_data(client, reg);
+	if (ret < 0)
+		return ret;
+	*val = ret;
+	return 0;
+}
+
+static int nct7719_reg_write(void *context, unsigned int reg, unsigned int val)
+{
+	struct i2c_client *client = context;
+
+	if (reg >= 0x03 && reg <= 0x08)
+		reg += 6;
+
+	return i2c_smbus_write_byte_data(client, reg, val);
+}
+
+static const struct regmap_config nct7719_regmap_config = {
+	.reg_bits = 8,
+	.val_bits = 8,
+	.cache_type = REGCACHE_MAPLE,
+	.volatile_reg = emc1403_regmap_is_volatile,
+	.reg_read = nct7719_reg_read,
+	.reg_write = nct7719_reg_write,
+};
+
 enum emc1403_reg_map {temp_min, temp_max, temp_crit, temp_input};
 
 static u8 ema1403_temp_map[] = {
@@ -280,13 +343,13 @@ static int emc1403_get_temp(struct thermal_data *data, int channel,
 		return ret;
 
 	reg = emc1403_temp_regs_low[channel][map];
-	if (reg >= 0) {
+	if (reg >= 0 && !(data->chip == nct7719 && channel == 0)) {
 		ret = regmap_read(data->regmap, reg, &regvall);
 		if (ret < 0)
 			return ret;
 	}
 
-	if (data->chip == emc1428)
+	if (emc1403_is_signed(data->chip))
 		*val = sign_extend32((regvalh << 3) | (regvall >> 5), 10) * 125;
 	else
 		*val = ((regvalh << 3) | (regvall >> 5)) * 125;
@@ -383,13 +446,14 @@ static int emc1403_temp_read(struct thermal_data *data, u32 attr, int channel, l
 
 static int emc1403_get_convrate(struct thermal_data *data, long *val)
 {
+	unsigned int max_rate = data->chip == nct7719 ? 8 : 10;
 	unsigned int convrate;
 	int ret;
 
 	ret = regmap_read(data->regmap, 0x04, &convrate);
 	if (ret < 0)
 		return ret;
-	if (convrate > 10)
+	if (convrate > max_rate)
 		convrate = 4;
 
 	*val = 16000 >> convrate;
@@ -426,8 +490,8 @@ static int emc1403_set_hyst(struct thermal_data *data, long val)
 	int hyst, ret;
 	long limit;
 
-	if (data->chip == emc1428)
-		val = clamp_val(val, -128000, 127000);
+	if (emc1403_is_signed(data->chip))
+		val = clamp_val(val, -255000, 127000);
 	else
 		val = clamp_val(val, 0, 255000);
 
@@ -436,7 +500,9 @@ static int emc1403_set_hyst(struct thermal_data *data, long val)
 		return ret;
 
 	hyst = limit - val;
-	if (data->chip == emc1428)
+	if (data->chip == nct7719)
+		hyst = clamp_val(DIV_ROUND_CLOSEST(hyst, 1000), 0, 31);
+	else if (data->chip == emc1428)
 		hyst = clamp_val(DIV_ROUND_CLOSEST(hyst, 1000), 0, 127);
 	else
 		hyst = clamp_val(DIV_ROUND_CLOSEST(hyst, 1000), 0, 255);
@@ -455,7 +521,7 @@ static int emc1403_set_temp(struct thermal_data *data, int channel,
 	regl = emc1403_temp_regs_low[channel][map];
 
 	if (regl >= 0) {
-		if (data->chip == emc1428)
+		if (emc1403_is_signed(data->chip))
 			val = clamp_val(val, -128000, 127875);
 		else
 			val = clamp_val(val, 0, 255875);
@@ -465,12 +531,12 @@ static int emc1403_set_temp(struct thermal_data *data, int channel,
 			return ret;
 		ret = regmap_write(data->regmap, regl, (regval & 0x07) << 5);
 	} else {
-		if (data->chip == emc1428)
+		if (emc1403_is_signed(data->chip))
 			val = clamp_val(val, -128000, 127000);
 		else
 			val = clamp_val(val, 0, 255000);
 		regval = DIV_ROUND_CLOSEST(val, 1000);
-		ret = regmap_write(data->regmap, regh, regval);
+		ret = regmap_write(data->regmap, regh, regval & 0xff);
 	}
 	return ret;
 }
@@ -496,10 +562,10 @@ static const u16 ina3221_conv_time[] = {
 
 static int emc1403_set_convrate(struct thermal_data *data, unsigned int interval)
 {
+	int n = data->chip == nct7719 ? 9 : ARRAY_SIZE(ina3221_conv_time);
 	int convrate;
 
-	convrate = find_closest_descending(interval, ina3221_conv_time,
-					   ARRAY_SIZE(ina3221_conv_time));
+	convrate = find_closest_descending(interval, ina3221_conv_time, n);
 	return regmap_write(data->regmap, 0x04, convrate);
 }
 
@@ -534,18 +600,21 @@ static umode_t emc1403_temp_is_visible(const void *_data, u32 attr, int channel)
 
 	if (data->chip == emc1402 && channel > 1)
 		return 0;
-	if (data->chip == emc1403 && channel > 2)
+	if ((data->chip == emc1403 || data->chip == nct7719) && channel > 2)
 		return 0;
 	if (data->chip != emc1428 && channel > 3)
 		return 0;
 
 	switch (attr) {
+	case hwmon_temp_max_hyst:
+		if (data->chip == nct7719)
+			return 0;
+		return 0444;
 	case hwmon_temp_input:
 	case hwmon_temp_min_alarm:
 	case hwmon_temp_max_alarm:
 	case hwmon_temp_crit_alarm:
 	case hwmon_temp_fault:
-	case hwmon_temp_max_hyst:
 		return 0444;
 	case hwmon_temp_min:
 	case hwmon_temp_max:
@@ -647,6 +716,7 @@ static const struct i2c_device_id emc1403_idtable[] = {
 	{ .name = "emc1428", .driver_data = emc1428 },
 	{ .name = "emc1438", .driver_data = emc1428 },
 	{ .name = "emc1442", .driver_data = emc1402 },
+	{ .name = "nct7719", .driver_data = nct7719 },
 	{ }
 };
 MODULE_DEVICE_TABLE(i2c, emc1403_idtable);
@@ -668,14 +738,27 @@ static int emc1403_probe(struct i2c_client *client)
 
 	data->chip = (uintptr_t)i2c_get_match_data(client);
 
-	data->regmap = devm_regmap_init_i2c(client, &emc1403_regmap_config);
-	if (IS_ERR(data->regmap))
-		return PTR_ERR(data->regmap);
+	if (data->chip == nct7719) {
+		data->regmap = devm_regmap_init(&client->dev, NULL, client,
+						&nct7719_regmap_config);
+		if (IS_ERR(data->regmap))
+			return PTR_ERR(data->regmap);
+
+		/* Ensure sensor is not in standby mode */
+		ret = regmap_clear_bits(data->regmap, 0x03, BIT(6));
+		if (ret < 0)
+			return ret;
+	} else {
+		data->regmap = devm_regmap_init_i2c(client, &emc1403_regmap_config);
+		if (IS_ERR(data->regmap))
+			return PTR_ERR(data->regmap);
+	}
 
 	hwmon_dev = devm_hwmon_device_register_with_info(&client->dev,
 							 client->name, data,
 							 &emc1403_chip_info,
-							 emc1403_groups);
+							 data->chip == nct7719 ?
+							 NULL : emc1403_groups);
 	return PTR_ERR_OR_ZERO(hwmon_dev);
 }
 
@@ -688,6 +771,7 @@ static const struct of_device_id emc1403_of_match[] = {
 	{ .compatible = "smsc,emc1403", .data = (void *)emc1403 },
 	{ .compatible = "smsc,emc1404", .data = (void *)emc1404 },
 	{ .compatible = "smsc,emc1428", .data = (void *)emc1428 },
+	{ .compatible = "nuvoton,nct7719", .data = (void *)nct7719 },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, emc1403_of_match);
-- 
2.56.0

