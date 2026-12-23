Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798058004;
	b=5ld0YvbkmnS7LuAbJqwC9xQ2N5oFEB5GQNdAeGtFO2sStYz/HE4S2psuKjpnpRvGgnwO
	 Ku0J5Bahr6iPWJNv8QLSO0RHpQPStAvidQF5I798kEKFKeCnmyQk3wCcOZWsolP+L4T20
	 9CEp+eTMsosENmrlOeqA86G40HEJAR2xr2xUG0A3TX/PmcLGNOcYjQetREH/qzqMxmdgb
	 2TULb0sS+4qwwSw7E4EotGSn4vJV5CG525gFdLNLtY/89g2Y8O5aHSRCfI23f6RvVz23u
	 4f18ozFCLe1hk7EFxqMhXfNwUZZ2TPm25akuf6Zzg+VsvAFiejEVFYeWMVEJGmfIEHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058004;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=X+OjwyvM0qx+25/Vry9nhMYNGGC6KabLbudJilfH+3o=;
	b=Y2vkFGrE7kzZ5as6CxaWjB3/OiyTgLLhnLn3MC5UioGapnTi5JaRCegLZendcyxiwQYF
	 ApTAcHVk8McsETMeJn0XR0XzrC1Yf/4mPLfwcpsy68SJLGGVEbI3nyKNXjDHqizuh5hTz
	 w5R1HSiR/5OIpdHJrSP/7BnpKV4FKA1QqI1kTHolFrRN883j4FsKnVe8ySkAq/L3+EUNl
	 NAqAEA46uyNEPwx1uh76RVDF0qwWM8hDYCZkcww+cUnfVPlYyOhAqW+bzAbQGjVjQm7aN
	 tZJeUh/q49M+aB4ZWf/TTdC5lIcSSeo4ycgSvZLoGUYvFVCuK0KpuKGuRJQPuz+fZDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=aZs69Etb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.120
Received: from sender6-pp-g120.zoho.com (sender6-pp-g120.zoho.com [165.173.180.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65F5606A31A;
	Wed, 23 Dec 2026 20:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=aZs69Etb
ARC-Seal: i=1; a=rsa-sha256; t=1798057822; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KQ8+J38ucM7eB+CSHxf21wiQRABUt5KodSmfmmDhLjloGXcCl/iwG2mJOH70lP3YUTYf3YgvCcOGMZ1k7LUsOdniZGAYz2NEGBYRPc8qWurhKf8ZFoQXhcVFRgOumcnZf9Z7Gl7zcv2wca9fcvqcX32vbcm8wvpo5QwOY7FTB1k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798057822; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=X+OjwyvM0qx+25/Vry9nhMYNGGC6KabLbudJilfH+3o=; 
	b=OdYyu2+QBVnqrYvplXC91e9BUnitYHFp1xVqykAY73WLgo7XZThQ9gN8x1JQYwKsQmu+9oSC2aF7hn/CZujeqhVsQ2l3aZXQbgVyhIdoEoRomcmPaSpY13Cl2RYrbwRjn0FJ0oCQ7T7yMSQ5FKc7vq92d+qnsFkS7kwmaZ55dvA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=aZs69EtbrztpNsS2egQE0/iSLTXUNAkQ6N/sVzfKT1Rp7IoHySVViHwisaCS2yY8dZHbwfVPii39PGqZiob8/SxZ13kQlhv/Y+I9JssnBHoATmoPa58jInFPo0Uz1pZUzNYdZnmlYgbnntM0bc+8GROlSpJUo2z+AvNlblqx5DY=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=X+OjwyvM0qx+25/Vry9nhMYNGGC6KabLbudJilfH+3o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798057821629526.3045832433036;
	Wed, 23 Dec 2026 12:30:21 -0800 (PST)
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
Subject: [PATCH v3 6/9] hwmon: (it87) Take ACPI global lock on resource conflicts
Date: Wed, 23 Dec 2026 12:29:19 -0800
Message-ID: <20261223202922.1968227-7-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223202922.1968227-1-brian@bmak.me>
References: <20261223202922.1968227-1-brian@bmak.me>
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

If ACPI claims the I/O ports of the chip, the driver only uses them if the
user sets ignore_resource_conflict=1, or acpi_enforce_resources to lax or
no. The ports are an index/data register pair. Nothing prevents ACPI from
changing the index register between the two port accesses of the driver, or
the other way around, and either side can end up accessing the wrong
register.

ACPI tables can request that the ACPI global lock is held while a field is
accessed. The tables of the Gigabyte Z890 AORUS ELITE WIFI7 do this for the
fields behind the index/data register pair:

  Field (SIO1, ByteAcc, Lock, WriteAsZeros)
  IndexField (SIO2, SIO3, ByteAcc, Lock, Preserve)

If the driver uses the I/O ports and ACPI claims them, take the ACPI global
lock while accessing the chip. Hold the lock for a complete update or
attribute write, which also covers read-modify-write sequences in the
driver. Return an error if the lock cannot be acquired.

The lock is also needed with acpi_enforce_resources=lax or no.

This was tested on the board above by reading the chip through this driver
and through gigabyte-wmi at the same time for 30 seconds, with the update
interval of this driver reduced to 5 ms to provoke collisions. There were
more than 77,000 wrong values without the lock, and none with it. When
writing limits, offsets, and beep settings through this driver instead,
there were more than 92,000 wrong values without the lock, and none with
it.

This does not help if the ACPI code does not take the lock, so continue not
to use the I/O ports by default if there is a conflict.

Hardware-reduced ACPI has no global lock, and acpi_acquire_global_lock()
always fails on kernels built with CONFIG_ACPI_REDUCED_HARDWARE_ONLY. Do
not take the lock on these kernels.

Signed-off-by: Brian Mak <brian@bmak.me>
---
 Documentation/hwmon/it87.rst |  4 ++
 drivers/hwmon/it87.c         | 81 +++++++++++++++++++++++++++++++-----
 2 files changed, 75 insertions(+), 10 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index 1fde64264259..490d0cb8cae3 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -251,6 +251,10 @@ Module Parameters
   Note: This is inherently risky since it means that both ACPI and this driver
   may access the chip at the same time. This can result in race conditions and,
   worst case, result in unexpected system reboots.
+  If ACPI claims the I/O ports and they are used, because of this parameter or
+  because of acpi_enforce_resources=lax or no, the driver takes the ACPI global
+  lock while it accesses the chip. This only prevents race conditions if the
+  ACPI code takes the lock as well, which depends on the system.
 
 * mmio int
 
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 5ab70cf1a611..bac660334460 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -225,6 +225,9 @@ static bool fix_pwm_polarity;
 /* Offset of EC registers from ISA base address */
 #define IT87_EC_OFFSET 5
 
+/* Maximum time to wait for the ACPI global lock */
+#define IT87_ACPI_LOCK_TIMEOUT_MS	800
+
 /* Size of the MMIO register window */
 #define IT87_MMIO_EXTENT 0x400
 
@@ -698,6 +701,7 @@ struct it87_sio_data {
 	u8 skip_temp;
 	u8 smbus_bitmap;
 	u8 ec_special_config;
+	bool acpi_lock;	/* I/O ports are shared with ACPI */
 };
 
 /*
@@ -716,6 +720,8 @@ struct it87_data {
 
 	u8 smbus_bitmap;	/* !=0 if SMBus needs to be disabled */
 	u8 ec_special_config;	/* EC special config register restore value */
+	bool acpi_lock;		/* Take ACPI global lock to access the chip */
+	u32 acpi_lock_handle;	/* Handle from acpi_acquire_global_lock() */
 
 	unsigned short addr;
 	void __iomem *mmio;	/* Remapped MMIO address if used */
@@ -1014,9 +1020,51 @@ static int smbus_enable(struct it87_data *data)
 	return 0;
 }
 
+static int it87_acpi_lock(struct it87_data *data)
+{
+	acpi_status status;
+
+	if (!data->acpi_lock)
+		return 0;
+
+	status = acpi_acquire_global_lock(IT87_ACPI_LOCK_TIMEOUT_MS,
+					  &data->acpi_lock_handle);
+	return ACPI_FAILURE(status) ? -EBUSY : 0;
+}
+
+static void it87_acpi_unlock(struct it87_data *data)
+{
+	if (data->acpi_lock)
+		acpi_release_global_lock(data->acpi_lock_handle);
+}
+
+/*
+ * Prevent ACPI and SMBus from accessing the chip.
+ * Must be called with data->update_lock held, except during initialization.
+ */
+static int it87_start_access(struct it87_data *data)
+{
+	int err;
+
+	err = it87_acpi_lock(data);
+	if (err)
+		return err;
+
+	err = smbus_disable(data);
+	if (err)
+		it87_acpi_unlock(data);
+	return err;
+}
+
+static void it87_end_access(struct it87_data *data)
+{
+	smbus_enable(data);
+	it87_acpi_unlock(data);
+}
+
 /*
  * Must be called with data->update_lock held, except during initialization.
- * Must be called with SMBus accesses disabled.
+ * Must be called between it87_start_access() and it87_end_access().
  * We ignore the IT87 BUSY flag at this moment - it could lead to deadlocks,
  * would slow down the IT87 access and should not be necessary.
  */
@@ -1031,7 +1079,7 @@ static int it87_read_value(struct it87_data *data, u8 reg)
 
 /*
  * Must be called with data->update_lock held, except during initialization.
- * Must be called with SMBus accesses disabled.
+ * Must be called between it87_start_access() and it87_end_access().
  * We ignore the IT87 BUSY flag at this moment - it could lead to deadlocks,
  * would slow down the IT87 access and should not be necessary.
  */
@@ -1117,7 +1165,7 @@ static int it87_lock(struct it87_data *data)
 	int err;
 
 	mutex_lock(&data->update_lock);
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		mutex_unlock(&data->update_lock);
 	return err;
@@ -1125,7 +1173,7 @@ static int it87_lock(struct it87_data *data)
 
 static void it87_unlock(struct it87_data *data)
 {
-	smbus_enable(data);
+	it87_end_access(data);
 	mutex_unlock(&data->update_lock);
 }
 
@@ -1140,7 +1188,7 @@ static struct it87_data *it87_update_device(struct device *dev)
 
 	if (time_after64(get_jiffies_64(), data->last_updated + HZ + HZ / 2) ||
 	    !data->valid) {
-		err = smbus_disable(data);
+		err = it87_start_access(data);
 		if (err) {
 			ret = ERR_PTR(err);
 			goto unlock;
@@ -1247,7 +1295,7 @@ static struct it87_data *it87_update_device(struct device *dev)
 		}
 		data->last_updated = get_jiffies_64();
 		data->valid = true;
-		smbus_enable(data);
+		it87_end_access(data);
 	}
 unlock:
 	mutex_unlock(&data->update_lock);
@@ -3907,6 +3955,7 @@ static int it87_probe(struct platform_device *pdev)
 	data->type = sio_data->type;
 	data->smbus_bitmap = sio_data->smbus_bitmap;
 	data->ec_special_config = sio_data->ec_special_config;
+	data->acpi_lock = sio_data->acpi_lock;
 	chip = &it87_devices[sio_data->type];
 	data->features = chip->features;
 	data->reg_pwm = chip->reg_pwm;
@@ -3947,7 +3996,7 @@ static int it87_probe(struct platform_device *pdev)
 
 	mutex_init(&data->update_lock);
 
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		return err;
 
@@ -3956,7 +4005,7 @@ static int it87_probe(struct platform_device *pdev)
 	    it87_read_value(data, IT87_REG_CHIPID) != 0x90) {
 		if (data->mmio)
 			dev_err(dev, "Chip not accessible through MMIO\n");
-		smbus_enable(data);
+		it87_end_access(data);
 		return -ENODEV;
 	}
 
@@ -4028,7 +4077,7 @@ static int it87_probe(struct platform_device *pdev)
 			data->has_temp_type |= BIT(i);
 	}
 
-	smbus_enable(data);
+	it87_end_access(data);
 
 	if (!sio_data->skip_vid) {
 		data->has_vid = true;
@@ -4132,7 +4181,7 @@ static struct platform_driver it87_driver = {
 
 static int __init it87_device_add(int index, unsigned short address,
 				  phys_addr_t mmio_address,
-				  const struct it87_sio_data *sio_data)
+				  struct it87_sio_data *sio_data)
 {
 	struct platform_device *pdev;
 	struct resource res = {
@@ -4156,6 +4205,18 @@ static int __init it87_device_add(int index, unsigned short address,
 			return err;
 	}
 
+	/*
+	 * If the I/O ports are used and ACPI claims them, take the ACPI global
+	 * lock while accessing the chip. This applies whether the conflict is
+	 * allowed by ignore_resource_conflict=1 or by acpi_enforce_resources=lax
+	 * or no. Kernels built only for hardware-reduced ACPI have no global lock.
+	 */
+	if (!mmio_address && !IS_ENABLED(CONFIG_ACPI_REDUCED_HARDWARE_ONLY) &&
+	    it87_acpi_claims_ports(address)) {
+		pr_info("Using ACPI global lock to access I/O ports\n");
+		sio_data->acpi_lock = true;
+	}
+
 	pdev = platform_device_alloc(DRVNAME, address);
 	if (!pdev)
 		return -ENOMEM;
-- 
2.56.1

