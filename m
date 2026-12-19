Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.89.44.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797640738;
	b=3SSAxjRwOXipkb8f6YUiHe6wxY9jkJpLaeLQVgaNadbqw+ldQB173FbCntt5QGMJbfOx
	 LhHB7meuau/O/XU9Qaz1cTSV53r/bLAcugN1IraZztZtSzXSYhQnKZPQewDlCJYtfEZXu
	 EDe6wFr1Uw0zpXy4n4l51UjwU3pRftkZ33g844nr6Go1Oim8D6YWSl4huHA6SQoPh2XPD
	 gTUTnqi0DfsbOKnWlx1wCjtLNrN+1M6JDkPdB+HHB+RmFQqjuATC1KsVyF20QdeAK6enW
	 p8pQKktv+WMezqs5hM/hMY2Augn712D2Y3/tLIBhCriuS+V76+tWLFvwFbOG5Fk7DDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797640738;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=h7x0twcKDA7AFZ+J6LqytDIa5JKar20C+v6Gwz4r7dA=;
	b=TBwaQDqvXIQLeKBtbQrgE2mHN/fTGfJe7Xpbn6zcJ0p40XpWM9a5kG3PG1RFvAoEmBZH
	 UUv64vad31ee/BdC6lnJqlfmr7huv4a4pwql1ozPWky3hRtBUUmDQnRsfblvhI6z9gN6R
	 7JFiYPvPDooYklFDGxzbSUVKQDYpCT0zCopF8Zq0boj6oADSI5NIND0OXPsb8bNIDqVpZ
	 igIBiYzVI+rgVorsdJwpE1Ls6OSKzWuyic3XIFANMfL6kSi3sHE3rpC61Dgy9P/cgdViu
	 puCTn6lQkDr6AkdcmPMd/Ex0tvnKBqigxmwUaEYIR5bPoLJOiXNfnwv6KsBUBfiGrJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0j0Wnniu;
	arc=none smtp.remote-ip=35.89.44.39
Received: from omta40.uswest2.a.cloudfilter.net (omta40.uswest2.a.cloudfilter.net [35.89.44.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94DF606A32E
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 00:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A94DF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=0j0Wnniu
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id eYVDxEV8dyb4YeiTQxQHgO; Sat, 19 Dec 2026 00:38:56 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id eiTPxQUjNZHbueiTPxu3WR; Sat, 19 Dec 2026 00:38:56 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b25d220
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=VwQbUJbxAAAA:8
 a=SwfifY9ysK_ydtNF-9gA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=h7x0twcKDA7AFZ+J6LqytDIa5JKar20C+v6Gwz4r7dA=; b=0j0WnniuTcnH4n6VRsnKEOqtQi
	pcLZ5HTZPD8vFBb9hy/OxIU+rjzRGX5uxoUKFyy9l5QTFX4gQYMFeoPO0AOHhz2cAhftJitpH1WB/
	1kpNrCudwBn5AXHGkdAvQetVnC+KQUTkAVg6Hcs/jegwksEdKVH0lbcfqNuuGJOm4Tm1ZFfFibKX9
	J2Dv6pdEtczbCcWWd3MZYsGDfPtbHw9t/HEvd3zPi2r6YQI2WUQTghVWrGtKpNQkUseuVMPD5U3bV
	oel6BtGYDLaDJMJQK9HkxsHtXO4YlYhI77xeO9D6Wsv5VesE53jH13YMicHFmoer5DIyugk2r3Z03
	cQSeEIIw==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:33536 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xeiTP-000000047F6-17qN;
	Sat, 19 Dec 2026 06:08:55 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [GIT PULL] hwmon updates for v7.5-rc1
Date: Fri, 18 Dec 2026 16:38:50 -0800
Message-ID: <20261219003854.4015637-1-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xeiTP-000000047F6-17qN
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:33536
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 3
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfA41i83+fU+H6iPAtBv2G30kPley7g8hZwvQeB+lKzZYl1kYBw6i4yxuhLaiKYoOMkSTU+MDCnyiPnPuziST4FdQWXK+0jlr6Awg9siHP8yWrlyyHnCf
 oCS+ycrhtQngOJ6PVCkMRre6hcdsK7De1P3oQFCMK8DoxZdRsUrcTcM64P4qTYhJFm6Q5A0kmkCC36ioQHPo16rir9YUs+DQwy23/CkBvnXX9d4qvXx8sjWD

Hi Linus,

Please pull hwmon updates for Linux v7.5-rc1 from signed tag:

    git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git hwmon-for-v7.5-rc1

Expected minor conflicts:

MAINTAINERS
	Against commit "media: add driver for StarTech USB3HDCAP"
	in the v4l-dvb tree

	Against commit ""reset: starfive: Add StarFive JHB100 System-0 reset driver"
	in the clk tree

	Resolution: Keep all changes

Documentation/hwmon/index.rst
	Against commit "hwmon: add Raspberry Pi PMIC driver"
	in the broadcom tree

	Resolution: Keep all changes

Thanks,
Guenter
------

The following changes since commit f6d1bb828be5f391126146200bc99f4b4ad0fee3:

  Merge tag 'net-7.4-rc8' of git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-12-17 13:22:09 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/groeck/linux-staging.git tags/hwmon-for-v7.5-rc1

for you to fetch changes up to cc857992480e1d4a9a945bbdcc3c63770cac488e:

  hwmon: (npcm750-pwm-fan) Enable compiler context analysis (2026-12-17 15:48:44 -0800)

----------------------------------------------------------------
Hardware monitoring updates for v7.5-rc1

Summary of hwmon subsystem updates for the v7.5 merge window:

* New drivers:

  - acer-aspire14-ec: Acer Aspire 14 AI (A14-52M/A14-52MT) EC fan driver.

  - fs1603: TDK FS160x and FS1006 uPOL converter driver.

  - lan969x-fan: Microchip LAN969x fan controller driver.

  - lenovo-shm-sensors: Lenovo shared-memory EC sensor window driver
    (NCT6801D and NCT6692D on ThinkStation P3 Tower).

  - msi_mystic_light: MSI Mystic Light USB HID controller voltage sensors.

  - pmbus/fs1412: TDK FS1412 and FS1525 uPOL PMBus regulator driver.

  - pmbus/rtq2886b: Richtek RTQ2886B PMBus regulator driver.

  - razer_pwm_pc_fan_controller: Razer PWM PC fan controller driver.

  - simatic-ipc-ec-sensors: Siemens Simatic IPC BX-54A EC sensors driver.

  - starfive-pwm-fan: StarFive JHB100 PWM fan controller driver.

* Removed drivers & legacy platform_data cleanup:

  - Remove unused ds620, f75375s, and max197 drivers.

  - Drop legacy platform_data probing from ads7828, emc2305, g762,
    gsc-hwmon, ltc4245, mcp3021, and shtc1.

* Subsystem-wide cleanups:

  - Convert 100 timestamp and sampling-interval checks across hwmon drivers
    from 32-bit jiffies to 64-bit jiffies or ktime.

  - Convert 31 hwmon and PMBus drivers to the 4-argument
    i2c_smbus_read_block_data() helper.

  - Replace #ifdef CONFIG_PM guards with pm_ptr() / pm_sleep_ptr() and
    DEFINE_SIMPLE_DEV_PM_OPS() in corsair-psu, jc42, lm75, nct6683,
    nzxt-kraken3, nzxt-smart2, and w83627hf.

* PMBus core & PMBus driver updates:

  - pmbus_core: support PMBus 1.3 relative VOUT command encoding, keep
    cached page and phase in sync with the hardware, clear only CML
    command/data faults at probe, add PMBUS_FORCE_PAGE_CHANGE (used by
    mp2975), and expose vout<page>_command in debugfs.

  - Chip support & fixes: ltc2978 (LT7170L, LT7171L, LT7175, LT7176P),
    max20751 (MAX20754 and OF table), max20830 (MAX20810, MAX20815,
    LTM4739, LTM4740), max16601 (VSA byte writes), max34440 (ADPM12886),
    mp9945 (MP9946), ucd9000 (UCD90320 monitor types), and xdp710.

* Other driver fixes & enhancements:
  - npcm750-pwm-fan: fix locking, DT validation, memory leaks, and
    compiler warnings, add lock annotations, and enable compiler context
    analysis.

  - nct6683: support MSI NCT6687D/NCT6687D-R fan control and read/write
    fan curves, restore fan mode on resume/unload, add ASRock customer
    IDs, and remove the 32 mV voltage scale.

  - nct6775: add NCT5525, NCT5525-S, ASUS PRIME B760M-K, and WS C246 PRO
    support, and avoid reading nonexistent PWM-mode registers.

  - coretemp: keep core temp_data on a list instead of a fixed IDA-indexed
    array, drop unused helpers, and document Panther Lake / Wildcat Lake.

  - peci (cputemp, dimmtemp): add Granite Rapids (GNR) support.

  - aquacomputer_d5next: add AMPINEL telemetry, validate incoming reports,
    skip unknown firmware offsets, and expire the initial cache.

  - asus-ec-sensors, asus_rog_ryujin, dell-smm-hwmon, yogafan: add new
    mainboard/laptop models, Ryujin III pump pwm1_enable, and multi-fan
    support.

  - USB/HID PM & concurrency fixes: serialize resume/reset_resume against
    probe/remove/sysfs in arctic_fan_controller, corsair-psu, nzxt-kraken3,
    and nzxt-smart2; use IRQ-safe locking in gigabyte_waterforce.

  - Additional chip/property support & fixes: lm75 (NCT7715, MAX31875),
    it87 (IT8607E, IT8686E), ina2xx (INA236, INA232 docs), tmp401 (channel
    labels), surface_fan (fan1_min), macsmc (sysfs fan_control check),
    emc1403 (table name fix), and ltc2947 (self-contained header).

* Device tree bindings & files outside drivers/hwmon/ and Documentation/hwmon/:

  - Documentation/devicetree/bindings/hwmon/: bindings for new drivers and
    updates for fan-common, jc42, lm75, ina2xx, ltc2978, max20830,
    mpq8785, pwm-fan, and tmp401.

  - Documentation/devicetree/bindings/vendor-prefixes.yaml and
    trivial-devices.yaml: TDK Corporation prefix and trivial compatibles
    (tdk,fs1412/fs1525, maxim,max20754, mps,mp9946), acked by DT
    maintainers.

  - include/linux/: add PMBUS_FORCE_PAGE_CHANGE to pmbus.h, and remove
    f75375s.h and 8 now-unused platform_data/*.h headers after driver
    removals and platform_data cleanups.

  - MAINTAINERS: add entries for new drivers, update coretemp maintainers,
    drop the explicit orphan MAX6650 entry, and list the hwmon and
    hwmon-next branches under HARDWARE MONITORING.

----------------------------------------------------------------
Abdurrahman Hussain (3):
      dt-bindings: vendor-prefixes: Add TDK Corporation
      dt-bindings: trivial-devices: Add TDK FS1412 and FS1525
      hwmon: (pmbus/fs1412) Add TDK FS1412 and FS1525 driver

Aditya Garg (1):
      hwmon: (macsmc) Allow enable writing to fan speeds by modifying sysfs

Alexis Czezar Torreno (1):
      hwmon: (pmbus/max34440): add support for adpm12886

Andrew Davis (1):
      hwmon: (emc1403) Fix table name to match driver

Anton Lundin (3):
      hwmon: (nct6775) Avoid reading nonexistent PWM-mode registers
      hwmon: (nct6775) Add support for NCT5525
      hwmon: (nct6775) Add support for NCT5525-S

Armin Wolf (1):
      hwmon: (dell-smm) Add Dell Pro Micro Plus QBM1250 to fan control whitelist

Arnd Bergmann (5):
      hwmon: ads7828: remove pdata based probing
      hwmon: mcp3021: remove platform_data probe support
      hwmon: shtc1: remove platform_data based probing
      hwmon: remove unused f75375s
      hwmon: Remove unused ds620 driver

Arthur Korn (2):
      hwmon: (pmbus/max16601) Support byte data writes on VSA rail
      hwmon: (pmbus) Clear only CML command and data faults during probe

Asaf Nuri Bertizlioğlu (4):
      hwmon: (nct6775) Add ASUS PRIME B760M-K
      hwmon: (coretemp) Remove unused for_each_sibling() and name_attr
      MAINTAINERS: Add myself as reviewer of the coretemp driver
      MAINTAINERS: Change my coretemp entry from reviewer to maintainer

Aveline Noir (3):
      hwmon: (coretemp) Keep core temp_data on a list
      hwmon: (coretemp) Add Panther Lake and Wildcat Lake to the docs
      MAINTAINERS: Add Aveline Noir as coretemp maintainer

Bart Van Assche (22):
      hwmon: (npcm750-pwm-fan) Serialize fan_cnt reads in npcm7xx_read_fan
      hwmon: (npcm750-pwm-fan) Return early in npcm7xx_fan_start_capture()
      hwmon: (npcm750-pwm-fan) Serialize fan polling register and state updates
      hwmon: (npcm750-pwm-fan) Set cooling device fields before registration
      hwmon: (npcm750-pwm-fan) Parse cooling-levels as 32-bit DT cells
      hwmon: (npcm750-pwm-fan) Validate DT PWM channel index
      hwmon: (npcm750-pwm-fan) Validate fan-tach-ch indices and loop counter
      hwmon: (npcm750-pwm-fan) Skip cooling device setup when THERMAL_OF is off
      hwmon: (npcm750-pwm-fan) Hold fan_lock when enabling fan channels
      hwmon: (npcm750-pwm-fan) Use guard(spinlock_irqsave) in npcm7xx_fan_isr
      hwmon: (npcm750-pwm-fan) Group per-module fan state in a struct
      hwmon: (npcm750-pwm-fan) Pass fan_module pointer as IRQ dev_id
      hwmon: (npcm750-pwm-fan) Free temporary fan_ch buffer on return
      hwmon: (npcm750-pwm-fan) Remove write-only cdev array
      hwmon: (npcm750-pwm-fan) Rename _data parameters to fix -Wshadow
      hwmon: (npcm750-pwm-fan) Remove unused register and bit macros
      hwmon: (npcm750-pwm-fan) Use dev_err_probe() for clock lookup failures
      hwmon: (npcm750-pwm-fan) Use dev_info() and %u for probe log
      hwmon: (npcm750-pwm-fan) Fix identifier typos
      hwmon: (npcm750-pwm-fan) Clean up header inclusions
      hwmon: (npcm750-pwm-fan) Add lock context annotations
      hwmon: (npcm750-pwm-fan) Enable compiler context analysis

Benedikt Niedermayr (2):
      hwmon: simatic-ipc-ec-sensors: add BX-54A EC driver
      docs: hwmon: introduce simatic-ipc-ec-sensors

Bruno Thomsen (2):
      dt-bindings: hwmon: ti,tmp401: Add channel nodes with label property
      hwmon: (tmp401) add channel label support

Carlos Jones Jr (2):
      dt-bindings: hwmon: max20830: Add MAX20810, MAX20815, LTM4739, LTM4740
      hwmon: (pmbus/max20830) Add support for MAX20810, MAX20815, LTM4739, LTM4740

Changhuang Liang (4):
      dt-bindings: hwmon: Add starfive,jhb100-pwm-fan
      hwmon: (starfive-pwm-fan) Add PWM fan driver for StarFive JHB100
      hwmon: (peci/cputemp) Add support for Granite Rapids (GNR)
      hwmon: (peci/dimmtemp) Add support for Granite Rapids (GNR)

ChiYuan Huang (2):
      dt-bindings: hwmon: pmbus/rtq2886b: Add Richtek RTQ2886B support
      hwmon: (pmbus/rtq2886b) Add driver for Richtek RTQ2886B

Christopher de Guzman (7):
      dt-bindings: hwmon: ltc2978: Add support for LT7175 and LT7176P
      hwmon: (pmbus/ltc2978) Add support for LT7175 and LT7176P
      hwmon: ltc2978: Document LT7175 and LT7176P support
      hwmon: ltc2978: Remove LT7170 and LT7171 from curr1 iin documentation
      dt-bindings: hwmon: ltc2978: Add LT7170L and LT7171L
      hwmon: (pmbus/ltc2978) Add support for LT7170L and LT7171L
      hwmon: ltc2978: Document LT7170L and LT7171L support

Darren Horrocks (1):
      hwmon: (nct6683) Add fan control for MSI boards with NCT6687D

Dawid Glazik (2):
      dt-bindings: trivial-devices: Add MPS MP9946
      hwmon: (pmbus/mp9945) Add support for MP9946

Debjit Ghosh (2):
      dt-bindings: trivial-devices: add maxim,max20754 compatible
      hwmon: (max20751): Add OF device ID table

Dmitry Torokhov (31):
      hwmon: (lineage-pem) use 4-argument i2c_smbus_read_block_data()
      hwmon: (lm93) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pt5161l) use 4-argument i2c_smbus_read_block_data()
      hwmon: (kb9002) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/acbel-fsg032) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/adm1266) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/aps-379) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/bpa-rs600) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/crps) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/d1u74t) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/dps920ab) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/fsp-3y) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/ibm-cffps) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/inspur-ipsps) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/ir35221) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/lt7182s) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/ltc4286) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/lx1308) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/max15301) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/max16601) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/max20730) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/mp5920) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/pim4328) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/pxe1610) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/q54sj108a2) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/stpddc60) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/tps53679) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/ucd9000) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/ucd9200) use 4-argument i2c_smbus_read_block_data()
      hwmon: (pmbus/zl6100) use 4-argument i2c_smbus_read_block_data()

Emfox Zhou (1):
      hwmon: (surface_fan) Expose fan1_min when minimum-speed command is supported

Ethan Jimmy (1):
      hwmon: (acer-aspire14-ec) Add driver for Acer Aspire 14 52MT and 52M fan

Eugene Shalygin (1):
      hwmon: (asus-ec-sensors) add ROG CROSSHAIR X870E DARK HERO

Felix Radensky (3):
      hwmon: (pmbus/core) Keep cached page and phase in sync with the chip
      hwmon: (pmbus/core) Add PMBUS_FORCE_PAGE_CHANGE flag
      hwmon: (pmbus/mp2975) Use PMBUS_FORCE_PAGE_CHANGE

Florian Fainelli (1):
      hwmon: ina2xx: document INA232 support

Georgi Vlaev (1):
      hwmon: (max20751): Add support for MAX20754

Guenter Roeck (118):
      hwmon: (gigabyte_waterforce) Make status_report_request_lock IRQ safe
      hwmon: (gigabyte_waterforce) Protect status report data with spinlock
      hwmon: (abituguru) Use 64-bit jiffies for update timestamp
      hwmon: (abituguru3) Use 64-bit jiffies for update timestamp
      hwmon: (acpi_power_meter) Use ktime for sensor sampling interval
      hwmon: (ad7414) Use 64-bit jiffies for update deadline
      hwmon: (ad7418) Use 64-bit jiffies for update timestamp
      hwmon: (adc128d818) Use 64-bit jiffies for update timestamp
      hwmon: (adm1025) Use 64-bit jiffies for update timestamp
      hwmon: (adm1026) Use 64-bit jiffies for update timestamps
      hwmon: (adm1029) Use 64-bit jiffies for update timestamp
      hwmon: (adm1031) Use ktime for sensor update interval
      hwmon: (adt7411) Use 64-bit jiffies for vref update deadline
      hwmon: (adt7462) Use 64-bit jiffies for update timestamps
      hwmon: (adt7470) Use 64-bit jiffies for update timestamps
      hwmon: (adt7475) Use 64-bit jiffies for measurement timestamp
      hwmon: (aquacomputer_d5next) Use ktime for status update timestamp
      hwmon: (asb100) Use 64-bit jiffies for update timestamp
      hwmon: (asc7621) Use 64-bit jiffies for update timestamps
      hwmon: (asus_atk0110) Use 64-bit jiffies for sensor cache timestamp
      hwmon: (asus_rog_ryujin) Use ktime for status validity timestamp
      hwmon: (asus_wmi_sensors) Use 64-bit jiffies for source cache timestamps
      hwmon: (atxp1) Use 64-bit jiffies and record update timestamp
      hwmon: (dme1737) Use 64-bit jiffies for update timestamps
      hwmon: (ds1621) Use ktime for update timestamp
      hwmon: (emc2103) Use 64-bit jiffies for update timestamp
      hwmon: (emc6w201) Use 64-bit jiffies for update timestamp
      hwmon: (f71805f) Use 64-bit jiffies for update timestamps
      hwmon: (f71882fg) Use 64-bit jiffies for update timestamps
      hwmon: (fschmd) Use 64-bit jiffies for update timestamp
      hwmon: (ftsteutates) Use 64-bit jiffies for update timestamp
      hwmon: (g760a) Use 64-bit jiffies for update timestamp
      hwmon: (g762) Use 64-bit jiffies for update timestamp
      hwmon: (gigabyte_waterforce) Use ktime for status validity timestamp
      hwmon: (gl518sm) Use 64-bit jiffies for update timestamp
      hwmon: (gl520sm) Use 64-bit jiffies for update timestamp
      hwmon: (hih6130) Use 64-bit jiffies for update timestamp
      hwmon: (hp-wmi-sensors) Use 64-bit jiffies for sensor cache timestamps
      hwmon: (ibmaem) Use 64-bit jiffies and record update timestamps
      hwmon: (ibmpex) Use 64-bit jiffies for update timestamp
      hwmon: (ina209) Use ktime for update timestamp
      hwmon: (it87) Use 64-bit jiffies for update timestamp
      hwmon: (kbatt) Use 64-bit jiffies for update deadline
      hwmon: (lineage-pem) Use 64-bit jiffies for update timestamp
      hwmon: (lm63) Use ktime for update timestamps
      hwmon: (lm77) Use 64-bit jiffies for update timestamp
      hwmon: (lm78) Use 64-bit jiffies for update timestamp
      hwmon: (lm80) Use 64-bit jiffies for update timestamp
      hwmon: (lm85) Use 64-bit jiffies for update timestamps
      hwmon: (lm87) Use 64-bit jiffies for update timestamp
      hwmon: (lm90) Use ktime for update timestamps
      hwmon: (lm93) Use 64-bit jiffies for update timestamp
      hwmon: (lm95241) Use ktime for update timestamp
      hwmon: (ltc4151) Use ktime for update timestamp
      hwmon: (ltc4215) Use ktime for update timestamp
      hwmon: (ltc4245) Use 64-bit jiffies for update timestamp
      hwmon: (ltc4261) Use ktime for update timestamp
      hwmon: (max16065) Use 64-bit jiffies for update timestamp
      hwmon: (max31790) Use 64-bit jiffies for update timestamp
      hwmon: (max6620) Use 64-bit jiffies for update timestamp
      hwmon: (max6650) Use 64-bit jiffies for update timestamp
      hwmon: (menf21bmc_hwmon) Use 64-bit jiffies for update timestamp
      hwmon: (nct6683) Use 64-bit jiffies for update timestamp
      hwmon: (nct6775) Use 64-bit jiffies for update timestamp
      hwmon: (nsa320-hwmon) Use 64-bit jiffies for update timestamp
      hwmon: (nzxt-kraken2) Use ktime for status report validity timestamp
      hwmon: (nzxt-kraken3) Use ktime for status report validity timestamp
      hwmon: (occ) Use 64-bit jiffies for poll and safe-state timestamps
      hwmon: (pc87360) Use 64-bit jiffies for update timestamp
      hwmon: (pc87427) Use 64-bit jiffies for update timestamp
      hwmon: (peci) Use 64-bit jiffies for sensor update timestamps
      hwmon: (powr1220) Use 64-bit jiffies for ADC update timestamps
      hwmon: (sch5627) Use 64-bit jiffies for update timestamps
      hwmon: (sch5636) Use 64-bit jiffies for update timestamp
      hwmon: (sht15) Use 64-bit jiffies for status and measurement timestamps
      hwmon: (sht21) Use ktime for measurement update timestamp
      hwmon: (sht3x) Use ktime for periodic mode update timestamp
      hwmon: (sht4x) Use 64-bit jiffies for poll timestamp
      hwmon: (shtc1) Use ktime for measurement update timestamp
      hwmon: (sis5595) Use 64-bit jiffies for update timestamp
      hwmon: (smsc47b397) Use 64-bit jiffies for update timestamp
      hwmon: (smsc47m1) Use 64-bit jiffies for update timestamp
      hwmon: (smsc47m192) Use 64-bit jiffies for update timestamp
      hwmon: (stts751) Use ktime for temperature and alert cache timestamps
      hwmon: (tc654) Use 64-bit jiffies for update timestamp
      hwmon: (tc74) Use ktime for temperature cache timestamp
      hwmon: (thmc50) Use ktime for register cache timestamp
      hwmon: (tmp421) Use ktime for temperature cache timestamp
      hwmon: (tmp464) Use ktime for fault register cache timestamp
      hwmon: (via686a) Use 64-bit jiffies for update timestamp
      hwmon: (vt1211) Use 64-bit jiffies for update timestamp
      hwmon: (vt8231) Use 64-bit jiffies for update timestamp
      hwmon: (w83627ehf) Use 64-bit jiffies for update timestamp
      hwmon: (w83627hf) Use 64-bit jiffies for update timestamp
      hwmon: (w83781d) Use 64-bit jiffies for update timestamp
      hwmon: (w83791d) Use 64-bit jiffies for update timestamp
      hwmon: (w83792d) Use 64-bit jiffies for update timestamp
      hwmon: (w83793) Use 64-bit jiffies for update timestamps
      hwmon: (w83795) Use 64-bit jiffies for update timestamp
      hwmon: (w83l785ts) Use 64-bit jiffies for update timestamp
      hwmon: (w83l786ng) Use 64-bit jiffies for update timestamp
      hwmon: (asus_rog_ryujin) Use ktime for pump source change timestamp
      hwmon: (asus_rog_ryujin) Update cached duty cycle after cooler PWM write
      hwmon: (msi_mystic_light) Rearrange code to simplify adding per-board read functions
      hwmon: (msi_mystic_light) Stop calling hid_hw_power()
      hwmon: (msi_mystic_light) Make sensor read function board specific
      hwmon: (msi_mystic_light) Add support for additional boards
      hwmon: (emc2305) Drop platform data support
      hwmon: (g762) Drop platform data support
      hwmon: (gsc-hwmon) Drop platform data support
      hwmon: (ltc4245) Drop platform data support
      hwmon: (max197) Remove driver
      MAINTAINERS: List branches associated with the hardware monitoring subsystem
      MAINTAINERS: Drop explicit entry for MAX6650
      hwmon: (arctic_fan_controller) Serialize reset_resume against probe/remove
      hwmon: (corsair-psu) Serialize resume against probe, remove, and hwmon/debugfs
      hwmon: (nzxt-kraken3) Serialize reset_resume against probe/remove
      hwmon: (nzxt-smart2) Serialize reset_resume against probe, remove, and hwmon

Hamza Mahfooz (2):
      hwmon: (nct6683) Report the duty cycle of NCT6687D-R system fans
      hwmon: (nct6683) Add fan control support for MSI boards with NCT6687D-R

Henry Burow (1):
      hwmon: (nct6775) Add WS C246 PRO to ASUS WMI monitoring list

Igor Velkov (1):
      dt-bindings: hwmon: pwm-fan: Reference the common fan schema

Ismael Ojeda Perez (1):
      hwmon: (it87) Add support for IT8607E

Ivan Popovych (1):
      hwmon: (dell-smm) Add Dell XPS 15 9550 to fan control whitelist

Jason Luo (1):
      hwmon: (pmbus/ucd9000) Add monitor types 5, 6, and 7 for UCD90320

Jiqi Li (4):
      hwmon: Add driver for the NCT6801D EC sensor window
      hwmon: Document the lenovo-shm-sensors driver
      hwmon: (lenovo-shm-sensors) Add support for the NCT6692D
      hwmon: (lenovo-shm-sensors) Document the NCT6692D

Johan Dahlin (4):
      hwmon: (nct6683) Add customer ID for ASRock B850 Steel Legend WiFi
      hwmon: (nct6683) Restore automatic fan control on driver removal
      hwmon: (nct6683) Enable fan control on ASRock B850 Steel Legend WiFi
      hwmon: (nct6683) Enable fan control on ASRock BC-250

John Erasmus Mari Geronimo (3):
      dt-bindings: hwmon: lm75: add MAX31875
      hwmon: (lm75) add MAX31875 documentation
      hwmon: (lm75) add MAX31875 support

John Roden (1):
      hwmon: (asus-ec-sensors) add ROG STRIX X670E-F GAMING WIFI

Kevin Jia (2):
      dt-bindings: hwmon: Add TDK FS160x and FS1006
      hwmon: (fs1603) Add driver for TDK FS160x and FS1006 uPOL converters

Kostiantyn Korn (1):
      hwmon: (asus-ec-sensors) Add support for PRIME Z590-A

Kyle Meyer (1):
      hwmon: (nct6683) Add customer ID for ASRock Z790 PG-ITX/TB4

LI-JIA-EN (1):
      hwmon: (yogafan) Add support for Lenovo Yoga 9 2-in-1 14ILL10

Lars Petter Mostad (1):
      hwmon: (pmbus_core) Support relative encoding of vout related commands

Matt Layher (1):
      hwmon: (asus-ec-sensors) add CPU_Opt fan for ROG STRIX X570-E GAMING

Niloy Meharchandani (1):
      hwmon: (pmbus/xdp710) Use dev_err_probe()

Paul Granger (1):
      hwmon: (dell-smm) Add Dell OptiPlex Micro Plus 7010 to fan control whitelist

Remy Demangeot (3):
      hwmon: (asus-ec-sensors) add MAXIMUS IX EXTREME
      hwmon: (asus-ec-sensors) add EXT_Sensor temperatures for MAXIMUS IX EXTREME
      hwmon: (asus-ec-sensors) add fan extension card fans for MAXIMUS IX EXTREME

Robert Marko (3):
      dt-bindings: hwmon: fan-common: reject zero pulses per revolution
      dt-bindings: hwmon: add Microchip LAN969x fan controller
      hwmon: Add Microchip LAN969x fan controller driver

Rosen Penev (2):
      hwmon: (it87) Add support for IT8686E
      hwmon: (dell-smm) Add Dell Precision M4800 to fan control whitelist

Samuel Herdman (1):
      hwmon: (nct6683) Add customer ID for ASRock X600DC-ITX

Sergio Melas (2):
      hwmon: (yogafan) Support more than two fans and add 3rd fan for Legion Pro 7 16AFR10H
      hwmon: (yogafan) Add support for additional Lenovo laptops

Shady Abu-Hussein (1):
      hwmon: (dell-smm) Add Dell Pro Precision 7 16 PW716260 to fan control whitelist

Sheng-Yuan Huang (2):
      dt-bindings: hwmon: lm75: Add Nuvoton NCT7715
      hwmon: (lm75) Add support for Nuvoton NCT7715

Tomasz Bojanowski (11):
      hwmon: Add driver for MSI Mystic Light controller voltage sensors
      hwmon: (nct6683) Remove the 32 mV voltage scale
      hwmon: (nct6683) Restore manual fan control after resume
      hwmon: (nct6683) Report the fan curves of MSI boards with NCT6687D-R
      hwmon: (nct6683) Factor out the NCT6687D-R fan configuration transaction
      hwmon: (nct6683) Make the fan curves of NCT6687D-R writable
      hwmon: (nct6683) Make pwmN_auto_channels_temp of NCT6687D-R writable
      hwmon: (nct6683) Document manual mode on unload and MSI-only fan curves
      hwmon: (nct6683) Report the step up and step down times of NCT6687D-R fans
      hwmon: (nct6683) Return -EBUSY if a fan curve is no longer supported
      hwmon: (nct6683) Keep the manual duty cycle if manual mode is set again

Uwe Kleine-König (1):
      hwmon: (ltc2947) Make ltc2947.h self-contained

Vas Zayarskiy (4):
      hwmon: (aquacomputer_d5next) Expire the initial sensor cache
      hwmon: (aquacomputer_d5next) Validate incoming status reports
      hwmon: (aquacomputer_d5next) Skip unknown firmware version offsets
      hwmon: (aquacomputer_d5next) Add AMPINEL telemetry support

Victor Chernyakin (8):
      hwmon: Add Razer PWM PC Fan Controller driver
      hwmon: corsair-psu: use pm_ptr() instead of #ifdef CONFIG_PM
      hwmon: jc42: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
      hwmon: lm75: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
      hwmon: nzxt-kraken3: use pm_ptr() instead of #ifdef CONFIG_PM
      hwmon: nzxt-smart2: use pm_ptr() instead of #ifdef CONFIG_PM
      hwmon: w83627hf: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS
      hwmon: nct6683: use pm_sleep_ptr() and DEFINE_SIMPLE_DEV_PM_OPS

Vincent Jardin (3):
      dt-bindings: hwmon: pmbus: mps,mpq8785: add #thermal-sensor-cells
      dt-bindings: hwmon: jedec,jc42: add #thermal-sensor-cells
      hwmon: (pmbus/core) Add a vout_command debugfs entry

Yuval Raviv (2):
      dt-bindings: hwmon: ina2xx: add ti,ina236 compatible
      hwmon: ina2xx: add support for TI INA236 power monitor

Zac Lanzon (1):
      hwmon: (asus_rog_ryujin) Add pwm1_enable for the Ryujin III pump

Zain Aboobacker (1):
      hwmon: (pmbus/mp2985) fix typos in comments

 .../devicetree/bindings/hwmon/fan-common.yaml      |   1 +
 .../devicetree/bindings/hwmon/jedec,jc42.yaml      |   3 +
 .../devicetree/bindings/hwmon/lltc,ltc2978.yaml    |  71 +-
 Documentation/devicetree/bindings/hwmon/lm75.yaml  |   3 +
 .../bindings/hwmon/microchip,lan9691-fan.yaml      |  79 ++
 .../bindings/hwmon/pmbus/adi,max20830.yaml         |   4 +
 .../bindings/hwmon/pmbus/mps,mpq8785.yaml          |   3 +
 .../bindings/hwmon/pmbus/richtek,rtq2886b.yaml     |  60 ++
 .../devicetree/bindings/hwmon/pwm-fan.yaml         |  22 +-
 .../bindings/hwmon/starfive,jhb100-pwm-fan.yaml    |  87 ++
 .../devicetree/bindings/hwmon/tdk,fs1603.yaml      |  53 ++
 .../devicetree/bindings/hwmon/ti,ina2xx.yaml       |   3 +
 .../devicetree/bindings/hwmon/ti,tmp401.yaml       |  47 +
 .../devicetree/bindings/trivial-devices.yaml       |   8 +
 .../devicetree/bindings/vendor-prefixes.yaml       |   2 +
 Documentation/hwmon/acer-aspire14-ec.rst           |  38 +
 Documentation/hwmon/ads7828.rst                    |  21 -
 Documentation/hwmon/aquacomputer_d5next.rst        |  13 +
 Documentation/hwmon/asus_ec_sensors.rst            |   4 +
 Documentation/hwmon/asus_rog_ryujin.rst            |   8 +-
 Documentation/hwmon/coretemp.rst                   |   3 +-
 Documentation/hwmon/ds620.rst                      |  38 -
 Documentation/hwmon/fs1412.rst                     | 124 +++
 Documentation/hwmon/fs1603.rst                     |  75 ++
 Documentation/hwmon/g762.rst                       |   4 +-
 Documentation/hwmon/ina2xx.rst                     |  28 +-
 Documentation/hwmon/index.rst                      |  12 +-
 Documentation/hwmon/it87.rst                       |  33 +-
 Documentation/hwmon/lan969x-fan.rst                |  53 ++
 Documentation/hwmon/lenovo-shm-sensors.rst         |  61 ++
 Documentation/hwmon/lm75.rst                       |  12 +-
 Documentation/hwmon/ltc2978.rst                    |  53 +-
 Documentation/hwmon/ltc4245.rst                    |   6 +-
 Documentation/hwmon/max197.rst                     |  70 --
 Documentation/hwmon/max20751.rst                   |  24 +-
 Documentation/hwmon/max20830.rst                   |  51 +-
 Documentation/hwmon/max34440.rst                   |  26 +-
 Documentation/hwmon/mp9945.rst                     |   6 +-
 Documentation/hwmon/msi_mystic_light.rst           | 111 +++
 Documentation/hwmon/nct6683.rst                    |  76 ++
 Documentation/hwmon/nct6775.rst                    |  10 +-
 Documentation/hwmon/pmbus-core.rst                 |  12 +-
 .../hwmon/razer_pwm_pc_fan_controller.rst          |  45 +
 Documentation/hwmon/rtq2886b.rst                   |  58 ++
 Documentation/hwmon/simatic-ipc-ec-sensors.rst     |  64 ++
 Documentation/hwmon/starfive-pwm-fan.rst           |  45 +
 Documentation/hwmon/surface_fan.rst                |  22 +-
 Documentation/hwmon/yogafan.rst                    |  22 +
 MAINTAINERS                                        |  89 +-
 drivers/hwmon/Kconfig                              | 157 +++-
 drivers/hwmon/Makefile                             |  12 +-
 drivers/hwmon/abituguru.c                          |   8 +-
 drivers/hwmon/abituguru3.c                         |   7 +-
 drivers/hwmon/acer-aspire14-ec.c                   | 255 ++++++
 drivers/hwmon/acpi_power_meter.c                   |  15 +-
 drivers/hwmon/ad7414.c                             |   6 +-
 drivers/hwmon/ad7418.c                             |   8 +-
 drivers/hwmon/adc128d818.c                         |   7 +-
 drivers/hwmon/adm1025.c                            |   7 +-
 drivers/hwmon/adm1026.c                            |  17 +-
 drivers/hwmon/adm1029.c                            |   7 +-
 drivers/hwmon/adm1031.c                            |  14 +-
 drivers/hwmon/ads7828.c                            |  37 +-
 drivers/hwmon/adt7411.c                            |  10 +-
 drivers/hwmon/adt7462.c                            |  19 +-
 drivers/hwmon/adt7470.c                            |  48 +-
 drivers/hwmon/adt7475.c                            |   6 +-
 drivers/hwmon/aquacomputer_d5next.c                | 115 ++-
 drivers/hwmon/arctic_fan_controller.c              |  30 +-
 drivers/hwmon/asb100.c                             |   8 +-
 drivers/hwmon/asc7621.c                            |  14 +-
 drivers/hwmon/asus-ec-sensors.c                    | 126 ++-
 drivers/hwmon/asus_atk0110.c                       |   9 +-
 drivers/hwmon/asus_rog_ryujin.c                    | 131 ++-
 drivers/hwmon/asus_wmi_sensors.c                   |   7 +-
 drivers/hwmon/atxp1.c                              |   6 +-
 drivers/hwmon/coretemp.c                           |  64 +-
 drivers/hwmon/corsair-psu.c                        |  54 +-
 drivers/hwmon/dell-smm-hwmon.c                     |  40 +
 drivers/hwmon/dme1737.c                            |  14 +-
 drivers/hwmon/ds1621.c                             |  10 +-
 drivers/hwmon/ds620.c                              | 255 ------
 drivers/hwmon/emc1403.c                            |   6 +-
 drivers/hwmon/emc2103.c                            |   6 +-
 drivers/hwmon/emc2305.c                            |  44 +-
 drivers/hwmon/emc6w201.c                           |   7 +-
 drivers/hwmon/f71805f.c                            |  12 +-
 drivers/hwmon/f71882fg.c                           |  15 +-
 drivers/hwmon/f75375s.c                            | 901 -------------------
 drivers/hwmon/fs1603.c                             | 498 +++++++++++
 drivers/hwmon/fschmd.c                             |   7 +-
 drivers/hwmon/ftsteutates.c                        |   7 +-
 drivers/hwmon/g760a.c                              |   7 +-
 drivers/hwmon/g762.c                               |  57 +-
 drivers/hwmon/gigabyte_waterforce.c                |  36 +-
 drivers/hwmon/gl518sm.c                            |   6 +-
 drivers/hwmon/gl520sm.c                            |   7 +-
 drivers/hwmon/gsc-hwmon.c                          |  72 +-
 drivers/hwmon/hih6130.c                            |   7 +-
 drivers/hwmon/hp-wmi-sensors.c                     |  12 +-
 drivers/hwmon/ibmaem.c                             |  53 +-
 drivers/hwmon/ibmpex.c                             |   7 +-
 drivers/hwmon/ina209.c                             |  14 +-
 drivers/hwmon/ina2xx.c                             |   5 +
 drivers/hwmon/it87.c                               |  57 +-
 drivers/hwmon/jc42.c                               |  14 +-
 drivers/hwmon/kb9002.c                             |   6 +-
 drivers/hwmon/kbatt.c                              |   8 +-
 drivers/hwmon/lan969x-fan.c                        | 441 ++++++++++
 drivers/hwmon/lenovo-shm-sensors.c                 | 585 +++++++++++++
 drivers/hwmon/lineage-pem.c                        |  24 +-
 drivers/hwmon/lm63.c                               |  20 +-
 drivers/hwmon/lm75.c                               |  62 +-
 drivers/hwmon/lm77.c                               |   6 +-
 drivers/hwmon/lm78.c                               |   6 +-
 drivers/hwmon/lm80.c                               |   7 +-
 drivers/hwmon/lm85.c                               |  14 +-
 drivers/hwmon/lm87.c                               |   7 +-
 drivers/hwmon/lm90.c                               |  20 +-
 drivers/hwmon/lm93.c                               |  21 +-
 drivers/hwmon/lm95241.c                            |  10 +-
 drivers/hwmon/ltc2947.h                            |   2 +
 drivers/hwmon/ltc4151.c                            |  10 +-
 drivers/hwmon/ltc4215.c                            |   9 +-
 drivers/hwmon/ltc4245.c                            |  30 +-
 drivers/hwmon/ltc4261.c                            |   9 +-
 drivers/hwmon/macsmc-hwmon.c                       |   2 +-
 drivers/hwmon/max16065.c                           |   7 +-
 drivers/hwmon/max197.c                             | 341 --------
 drivers/hwmon/max31790.c                           |   7 +-
 drivers/hwmon/max6620.c                            |   7 +-
 drivers/hwmon/max6650.c                            |   7 +-
 drivers/hwmon/mcp3021.c                            |  23 +-
 drivers/hwmon/menf21bmc_hwmon.c                    |  19 +-
 drivers/hwmon/msi_mystic_light.c                   | 450 ++++++++++
 drivers/hwmon/nct6683.c                            | 974 +++++++++++++++++++--
 drivers/hwmon/nct6775-core.c                       | 155 +++-
 drivers/hwmon/nct6775-platform.c                   |  21 +
 drivers/hwmon/nct6775.h                            |   7 +-
 drivers/hwmon/npcm750-pwm-fan.c                    | 439 ++++++----
 drivers/hwmon/nsa320-hwmon.c                       |   7 +-
 drivers/hwmon/nzxt-kraken2.c                       |  37 +-
 drivers/hwmon/nzxt-kraken3.c                       |  68 +-
 drivers/hwmon/nzxt-smart2.c                        |  54 +-
 drivers/hwmon/occ/common.c                         |  12 +-
 drivers/hwmon/occ/common.h                         |   4 +-
 drivers/hwmon/pc87360.c                            |   7 +-
 drivers/hwmon/pc87427.c                            |   8 +-
 drivers/hwmon/peci/common.h                        |  12 +-
 drivers/hwmon/peci/cputemp.c                       |  21 +
 drivers/hwmon/peci/dimmtemp.c                      |  33 +-
 drivers/hwmon/pmbus/Kconfig                        |  46 +-
 drivers/hwmon/pmbus/Makefile                       |   2 +
 drivers/hwmon/pmbus/acbel-fsg032.c                 |  16 +-
 drivers/hwmon/pmbus/adm1266.c                      |  25 +-
 drivers/hwmon/pmbus/aps-379.c                      |   3 +-
 drivers/hwmon/pmbus/bpa-rs600.c                    |   5 +-
 drivers/hwmon/pmbus/crps.c                         |   5 +-
 drivers/hwmon/pmbus/d1u74t.c                       |   8 +-
 drivers/hwmon/pmbus/dps920ab.c                     |   6 +-
 drivers/hwmon/pmbus/fs1412.c                       | 171 ++++
 drivers/hwmon/pmbus/fsp-3y.c                       |   3 +-
 drivers/hwmon/pmbus/ibm-cffps.c                    |   5 +-
 drivers/hwmon/pmbus/inspur-ipsps.c                 |   4 +-
 drivers/hwmon/pmbus/ir35221.c                      |   6 +-
 drivers/hwmon/pmbus/lt7182s.c                      |   6 +-
 drivers/hwmon/pmbus/ltc2978.c                      |  27 +-
 drivers/hwmon/pmbus/ltc4286.c                      |   8 +-
 drivers/hwmon/pmbus/lx1308.c                       |   9 +-
 drivers/hwmon/pmbus/max15301.c                     |   4 +-
 drivers/hwmon/pmbus/max16601.c                     |  26 +-
 drivers/hwmon/pmbus/max20730.c                     |   9 +-
 drivers/hwmon/pmbus/max20751.c                     |  59 +-
 drivers/hwmon/pmbus/max20830.c                     |  10 +-
 drivers/hwmon/pmbus/max34440.c                     |  51 +-
 drivers/hwmon/pmbus/mp2975.c                       |  29 +-
 drivers/hwmon/pmbus/mp2985.c                       |  10 +-
 drivers/hwmon/pmbus/mp5920.c                       |   3 +-
 drivers/hwmon/pmbus/mp9945.c                       |   7 +-
 drivers/hwmon/pmbus/pim4328.c                      |   4 +-
 drivers/hwmon/pmbus/pmbus.c                        |   4 +-
 drivers/hwmon/pmbus/pmbus.h                        |   1 +
 drivers/hwmon/pmbus/pmbus_core.c                   | 261 +++++-
 drivers/hwmon/pmbus/pxe1610.c                      |   2 +-
 drivers/hwmon/pmbus/q54sj108a2.c                   |  27 +-
 drivers/hwmon/pmbus/rtq2886b.c                     | 118 +++
 drivers/hwmon/pmbus/stpddc60.c                     |   4 +-
 drivers/hwmon/pmbus/tps53679.c                     |   9 +-
 drivers/hwmon/pmbus/ucd9000.c                      |  22 +-
 drivers/hwmon/pmbus/ucd9200.c                      |   4 +-
 drivers/hwmon/pmbus/xdp710.c                       |  18 +-
 drivers/hwmon/pmbus/zl6100.c                       |   2 +-
 drivers/hwmon/powr1220.c                           |   6 +-
 drivers/hwmon/pt5161l.c                            |   5 +-
 drivers/hwmon/razer_pwm_pc_fan_controller.c        | 585 +++++++++++++
 drivers/hwmon/sch5627.c                            |  26 +-
 drivers/hwmon/sch5636.c                            |   7 +-
 drivers/hwmon/sht15.c                              |  16 +-
 drivers/hwmon/sht21.c                              |  11 +-
 drivers/hwmon/sht3x.c                              |  13 +-
 drivers/hwmon/sht4x.c                              |   8 +-
 drivers/hwmon/shtc1.c                              |  32 +-
 drivers/hwmon/simatic-ipc-ec-sensors.c             | 578 ++++++++++++
 drivers/hwmon/sis5595.c                            |   6 +-
 drivers/hwmon/smsc47b397.c                         |   7 +-
 drivers/hwmon/smsc47m1.c                           |   7 +-
 drivers/hwmon/smsc47m192.c                         |   8 +-
 drivers/hwmon/starfive-pwm-fan.c                   | 834 ++++++++++++++++++
 drivers/hwmon/stts751.c                            |  24 +-
 drivers/hwmon/surface_fan.c                        | 122 ++-
 drivers/hwmon/tc654.c                              |   7 +-
 drivers/hwmon/tc74.c                               |   8 +-
 drivers/hwmon/thmc50.c                             |  13 +-
 drivers/hwmon/tmp401.c                             |  36 +
 drivers/hwmon/tmp421.c                             |  10 +-
 drivers/hwmon/tmp464.c                             |  11 +-
 drivers/hwmon/via686a.c                            |   6 +-
 drivers/hwmon/vt1211.c                             |   7 +-
 drivers/hwmon/vt8231.c                             |   8 +-
 drivers/hwmon/w83627ehf.c                          |  10 +-
 drivers/hwmon/w83627hf.c                           |  23 +-
 drivers/hwmon/w83781d.c                            |   8 +-
 drivers/hwmon/w83791d.c                            |   8 +-
 drivers/hwmon/w83792d.c                            |   9 +-
 drivers/hwmon/w83793.c                             |  17 +-
 drivers/hwmon/w83795.c                             |   8 +-
 drivers/hwmon/w83l785ts.c                          |   7 +-
 drivers/hwmon/w83l786ng.c                          |   8 +-
 drivers/hwmon/yogafan.c                            | 120 ++-
 include/linux/f75375s.h                            |  21 -
 include/linux/platform_data/ads7828.h              |  26 -
 include/linux/platform_data/ds620.h                |  22 -
 include/linux/platform_data/emc2305.h              |  28 -
 include/linux/platform_data/g762.h                 |  24 -
 include/linux/platform_data/gsc_hwmon.h            |  45 -
 include/linux/platform_data/ltc4245.h              |  17 -
 include/linux/platform_data/max197.h               |  23 -
 include/linux/platform_data/shtc1.h                |  14 -
 include/linux/pmbus.h                              |  11 +
 239 files changed, 9775 insertions(+), 3276 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/hwmon/microchip,lan9691-fan.yaml
 create mode 100644 Documentation/devicetree/bindings/hwmon/pmbus/richtek,rtq2886b.yaml
 create mode 100644 Documentation/devicetree/bindings/hwmon/starfive,jhb100-pwm-fan.yaml
 create mode 100644 Documentation/devicetree/bindings/hwmon/tdk,fs1603.yaml
 create mode 100644 Documentation/hwmon/acer-aspire14-ec.rst
 delete mode 100644 Documentation/hwmon/ds620.rst
 create mode 100644 Documentation/hwmon/fs1412.rst
 create mode 100644 Documentation/hwmon/fs1603.rst
 create mode 100644 Documentation/hwmon/lan969x-fan.rst
 create mode 100644 Documentation/hwmon/lenovo-shm-sensors.rst
 delete mode 100644 Documentation/hwmon/max197.rst
 create mode 100644 Documentation/hwmon/msi_mystic_light.rst
 create mode 100644 Documentation/hwmon/razer_pwm_pc_fan_controller.rst
 create mode 100644 Documentation/hwmon/rtq2886b.rst
 create mode 100644 Documentation/hwmon/simatic-ipc-ec-sensors.rst
 create mode 100644 Documentation/hwmon/starfive-pwm-fan.rst
 create mode 100644 drivers/hwmon/acer-aspire14-ec.c
 delete mode 100644 drivers/hwmon/ds620.c
 delete mode 100644 drivers/hwmon/f75375s.c
 create mode 100644 drivers/hwmon/fs1603.c
 create mode 100644 drivers/hwmon/lan969x-fan.c
 create mode 100644 drivers/hwmon/lenovo-shm-sensors.c
 delete mode 100644 drivers/hwmon/max197.c
 create mode 100644 drivers/hwmon/msi_mystic_light.c
 create mode 100644 drivers/hwmon/pmbus/fs1412.c
 create mode 100644 drivers/hwmon/pmbus/rtq2886b.c
 create mode 100644 drivers/hwmon/razer_pwm_pc_fan_controller.c
 create mode 100644 drivers/hwmon/simatic-ipc-ec-sensors.c
 create mode 100644 drivers/hwmon/starfive-pwm-fan.c
 delete mode 100644 include/linux/f75375s.h
 delete mode 100644 include/linux/platform_data/ads7828.h
 delete mode 100644 include/linux/platform_data/ds620.h
 delete mode 100644 include/linux/platform_data/emc2305.h
 delete mode 100644 include/linux/platform_data/g762.h
 delete mode 100644 include/linux/platform_data/gsc_hwmon.h
 delete mode 100644 include/linux/platform_data/ltc4245.h
 delete mode 100644 include/linux/platform_data/max197.h
 delete mode 100644 include/linux/platform_data/shtc1.h
