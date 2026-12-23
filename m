Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798057889;
	b=CHRfByIwGCN/pkMKXEsrO/Vr1F2HCiX9ZBbI2QcGsdLc0b9vpSXUBcI6CmbSPtf2ijvv
	 evmO2VNHXyfd3M1KaY7sZJk9m3wmj5a/1eK14K0xX30/m/kUmhfkflawjEAL4oWkMhFgb
	 76Fa2DmWCp5FPoibYWzgBM0WGmBrcJxce3P4iOxlYFZfG22qV7bxFYAXrPQ442kunSp6i
	 1q6YviDVNOz6mF++UZ79c1rvi+mx2Gafv3O/6BybEJKksfnrjbcnvHCrs8FWeQURxToUU
	 5RdevA0SJZ/k8FQbjs1836SzB3dVlKT8XZOdBb7fgka4Mn1KXBuXndf09iEiTqgS8kA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057889;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=A2eEhpVtC3SKz0t/DCfdVvA/O8iZJQNxyVNTjoeoZEs=;
	b=pd4mZuR8Ct7wEFFYYSMVWcpgXPyvcW8LKC7lzQYDoKqQPqVO/tt/f+cBu94bMare3PPs
	 lVitbr2b+kqeMQuAPjLOwG+RYI6tnb5JVwxCCiyRakDTj5dAPjsiIRMw5RncoASSAVfIC
	 9nuZDYhH8HPH+ofOOc9zLNGd+jnD24o3nCQaQZaXGnjs/5Uz/qh9CxIqwGGDEr0xAwgA8
	 hKD21GUEMCT8Zsm6xxNJZozY7HzdmN++gjHyANaDPzT3fH8Gnkl0RieEZWiJWkKXCAczy
	 uFvc0CybGv/jZqYUNucfC9bs+CW3OOCAZLmFFt4dRUG8p3ET5wBvozRnJNn+iii7V/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b="b+f/GBD4";
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D8C5606A33F;
	Wed, 23 Dec 2026 20:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D8C5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=b+f/GBD4
ARC-Seal: i=1; a=rsa-sha256; t=1798057818; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Q2PjqbE4iG5aSw6dMc7C0PwaTwG8QBDDcYGE8tSO1HXg+z9hNa2QeNKaCihz4nlXJSpxKRI8HpRD3IuyuFCv5kJIhyBAl6DRTHgy27hLGlVq6Lv7gAcm4cuCrMIb9fFmwY1ZuQX1NDnWmVCC9YEaTskUlR9JiECUYpL78TMy//8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798057818; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=A2eEhpVtC3SKz0t/DCfdVvA/O8iZJQNxyVNTjoeoZEs=; 
	b=cNv9YdLmVgsiYkdpq0N5UiPEXkMHtKVUsHmATUgMW8vvCnCXEGvZ/Bh0xFO16f3KpqjzHlgkCd9dPA1aAPoxjolJBDSP7ihjQypN0PA4jm2G20oSolUeYcOv5hx91UgoTIa1hWPFA05zuo1dfn7QEXxb1gtRfQtHmAeNSLDAhLo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=b+f/GBD4+IO1AJ3qoUsQWXyy6arsIQ3+0po+zhUFtmrVF4uH6SpBxshojTYwOzYA2tw+nX2ugFrH0fkk474enOgbt2JD6Fv8oGbV35fR0v7CspL+aTW3j3MKq/hMRLczDRagteSkpz0Q8HFpK5ttTjn3/uwueDJMaQU05ndNc2I=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=A2eEhpVtC3SKz0t/DCfdVvA/O8iZJQNxyVNTjoeoZEs=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 17980578166081019.6697344716464;
	Wed, 23 Dec 2026 12:30:16 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Guenter Roeck <linux@roeck-us.net>,
	Jean Delvare <jdelvare@suse.com>
Cc: linux-hwmon@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Frank Crawford <frank@crawford.emu.id.au>,
	Brian Mak <brian@bmak.me>
Subject: [PATCH v3 0/9] hwmon: (it87) Add IT8696E support, MMIO, and fan control fixes
Date: Wed, 23 Dec 2026 12:29:13 -0800
Message-ID: <20261223202922.1968227-1-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External

This series adds support for the ITE IT8696E Super I/O chip, which is used
on recent Gigabyte boards, and fixes issues found during testing.

Patch 1 restores the start value of the fan curve when leaving manual mode,
on chips with the newer automatic fan control. The manual duty cycle and
the start value share a register, so the start value is overwritten in
manual mode. Without this patch, a case fan on my machine retains its
manually set speed when switching from manual to automatic mode.

Patch 2 reads the temperature sensor types in the probe function, while
SMBus accesses are disabled. On chips which need SMBus accesses disabled,
the types are currently read with SMBus accesses enabled when the sysfs
attributes are created. This is also in preparation for patch 6.

Patch 3 adds support for the IT8696E through the I/O ports.

Patch 4 fixes false alarms for in5 and in6 on the IT8696E. High limit
register values of 0x80 and above, including the default, always trigger an
alarm for these two inputs. The high limits are restricted to the range
that works. It appears this issue only affects the IT8696E, so other chips
are not changed. On the IT8696E, the low limits of these inputs have no
effect, so in5_min and in6_min are not created.

Patch 5 adds MMIO support for the IT8696E. On my machine, the ACPI tables
claim the I/O ports of the chip, and the driver refuses to load unless
ignore_resource_conflict=1 is set. With this patch, the driver uses MMIO in
this case, provided that the BIOS has enabled it. This also applies with
acpi_enforce_resources=lax or no. The I/O ports are still used if there is
no conflict, or if ignore_resource_conflict=1 is set. Other chips are not
affected, unless the user sets mmio=1, which skips the check for whether
the chip supports MMIO.

Patch 6 takes the ACPI global lock if the driver uses the I/O ports and
ACPI claims them. This can happen with ignore_resource_conflict=1, or with
acpi_enforce_resources=lax or no. This applies to all chips. It is only
effective if the ACPI code takes the lock as well, so the I/O ports are
still not used by default if there is a conflict.

Patch 7 adds limits, alarms, beep settings, and offsets for temp4 to temp6
on the IT8696E. The low limits of temp5 and temp6 have no effect, so
temp5_min and temp6_min are not created.

Patch 8 enables the low limits of temp1 to temp4 on the IT8696E, which do
not trigger alarms by default. It changes the default of these limits from
127 C to -128 C, so there are no alarms initially, until the user sets and
triggers the limits.

Patch 9 restores the limits, temperature offsets, and beep settings after
resume, since some systems reset the chip during suspend. This applies to
all chips. Fan control settings are not restored.

There is no public datasheet for this chip. However, the changes were
tested on my machine.

Test results on a Gigabyte Z890 AORUS ELITE WIFI7:
- Manual fan control and the return to automatic mode work through MMIO and
  through the I/O ports with the ACPI global lock.
- The start value of the fan curve is restored when switching back to
  automatic mode, and the fan returns to its normal speed.
- in5 and in6 do not report false alarms anymore. Alarms now work properly.
- The driver selects MMIO or the I/O ports as expected for the different
  values of the mmio and ignore_resource_conflict parameters.
- Sensor readings through the I/O ports and MMIO work properly.
- Reading the chip through gigabyte-wmi while this driver reads or writes
  it results in wrong values without the ACPI global lock, and none with
  it. The update interval was reduced to 5 ms for these tests.
- High limits of temp4 to temp6 work properly, and offsets change the
  reading of the right input. Negative high limits do not work for temp5,
  but do for the other temperature inputs.
- The low limits of temp1 to temp4 work properly, even across suspend and
  resume.
- Fans and temperatures are correct after suspend and resume, both with the
  I/O ports and with MMIO. The chip is reset during suspend on my machine.
  All voltage, fan, and temperature limits, the offsets, and the beep
  settings are restored.

Changes in v3:
- Patch 1: Do not change the cached duty cycle when switching to automatic
  mode, so that pwmN_enable cannot briefly report the wrong mode. This
  addresses the review of v2 by Sashiko.
- Patch 7: Do not create temp5_min and temp6_min on the IT8696E, since the
  low limits of these inputs have no effect.
- Patch 9: Do not restore the low limits of temp5 and temp6 on the IT8696E.

Changes in v2:
- Patch 4: Do not create in5_min and in6_min on the IT8696E, and do not
  write their registers. Store only the clamped value of a high limit.
  Rename it to "hwmon: (it87) Fix in5 and in6 limits on IT8696E".
- Patch 5: Check for the conflict with acpi_check_address_range(), which
  does not log a warning, and which also reports the conflict with
  acpi_enforce_resources=lax or no.
- Patch 6: Take the ACPI global lock if the I/O ports are used because of
  acpi_enforce_resources=lax or no. Do not take it on kernels built with
  CONFIG_ACPI_REDUCED_HARDWARE_ONLY. Drop the stubs for CONFIG_ACPI=n, as
  they are not needed.
- Patch 8: Skip temperature sensors which are not present, and low limits
  which are already enabled.
- Patch 9: Do not restore the low limits of in5 and in6 on the IT8696E.

The v2 changes mainly address the review of v1 by Sashiko.

v2: https://lore.kernel.org/linux-hwmon/20261221221542.12374-1-brian@bmak.me/T/#u
v1: https://lore.kernel.org/all/20261221092829.1053733-1-brian@bmak.me/

Based on the latest hwmon-next tree.

Guenter, patches 5 and 7 are based on code you wrote for the out-of-tree
driver. Patch 5 is based on your MMIO support (commits "Add MMIO support",
"Fix mmio resource request", and "Print MMIO address into kernel log").
Patch 7 is based on your limit support (commits "Add limit support for temp
4-6", "Various improvements", and "Fix up temp offset register addresses").
In patch 5, new behavior includes using MMIO by default on the IT8696E when
encountering an ACPI resource conflict, and mmio=1 for other chips. In
patch 7, new behavior includes the alarm bit of temp6 and the restriction
to the IT8696E. The changes that patches 5 and 7 are based on are only
acknowledged in the commit messages of both patches. Would you prefer to be
credited differently, such as with authorship or a Co-developed-by tag?

Brian Mak (9):
  hwmon: (it87) Restore start pwm value when leaving manual mode
  hwmon: (it87) Read temperature sensor types in probe
  hwmon: (it87) Add support for IT8696E
  hwmon: (it87) Fix in5 and in6 limits on IT8696E
  hwmon: (it87) Add MMIO support for IT8696E
  hwmon: (it87) Take ACPI global lock on resource conflicts
  hwmon: (it87) Add limits and offsets for temp4 to temp6 on IT8696E
  hwmon: (it87) Enable low limits of temp1 to temp4 on IT8696E
  hwmon: (it87) Restore limits and settings after resume

 Documentation/hwmon/it87.rst |  65 +++-
 drivers/hwmon/Kconfig        |   4 +-
 drivers/hwmon/it87.c         | 627 ++++++++++++++++++++++++++++++-----
 3 files changed, 600 insertions(+), 96 deletions(-)


base-commit: cc857992480e1d4a9a945bbdcc3c63770cac488e
-- 
2.56.1

