Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891541;
	b=RFCv9qzUqydGdkNk4uJJQWs6vfXXEowBQh2KLPDI9DqS2iaHjPi/Ubiazl7/iwtJN29q
	 /EFtQ42xz12J8abiDFhbyhMlK4g43C2/TeGX47sz6NI1t3WVJJ6jXERRvpSVEutU408os
	 9IBRRyPuGlMLt5tDS2SAkirjVbgPjjwTLcSzDhRONJz/7Qobqsu3Go0TufDa7O0aGC3yW
	 NIOOeN3JxQL7EcYNpWNQOkmMsVUeR4rjX/xh612eCE28SvMTs34o6uvPEqK4L1WpylEXT
	 82kmo9uW6biMK/lnEXMOcodC+15iBKQ8oQ5JRz3aE+P/pGlwDD2do0FaQpQ6azUP/Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891541;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=H8LztDVd3J27inWrDnTlrEXv6x3LfTsaM0wDv2OXs/o=;
	b=j6WFc4hzWTRXJ+NMyEQp+43oiex1wXKScX1pOQpBd4O7BuAuOX957voh1Auck1D3dvoJ
	 dv0SZTHjQaXFX583N9whdGqMh11OLyoaDRlahyTmA+CBiKLfl1zp7p+TQMLWRt0XWOmNI
	 EOcBO27DINiOgUO5SkDdm0aS1m/zT5gbAiSt856znWI6uNXoYZXEAqdnX8VjTnwjMUdN/
	 DtolthaC7GJR2rFNB9b4wpn8+wGemReV683MXjj9QYL7pVUvg1Er+/gw/NvK0jmpBvcDY
	 1A+Y7NkWPheg/TsCUWyl731V2Y5S13Bd4m6KTnHTE5ctBpIhCSPrrMoN6j38tvN8IHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=IAkzeUmf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.108
Received: from sender5-pp-e108.zoho.com (sender5-pp-e108.zoho.com [165.173.182.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A59A5606A31A;
	Mon, 21 Dec 2026 22:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A59A5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=IAkzeUmf
ARC-Seal: i=1; a=rsa-sha256; t=1797891369; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=jGjKCfwcbGE9r12alZD1oYD3j+ceRhxOXwoovjUs5q2wSZo4ltq1tZjuUCO7xNmsNg8gjblArHuZgz6vyBhFAv0+bdY3sAx3aDKQmSdod71bjPyXKl9YdiFaCPFQvwngs9EiffyeKTN7kY2fhQCcmnhSacQDPZtAUDbdZ0ZPj1Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797891369; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=H8LztDVd3J27inWrDnTlrEXv6x3LfTsaM0wDv2OXs/o=; 
	b=LN3Kz49bOnGLwSArFkCZPzuWnp4MwKlydONw0iUv78hr30gvexyutJWWEtB3juPNM6Mc3PHm4vlg3e53u6gfw9/grJdSQ6yklawRNgHsHxOt9LA7LtoRUNwB2LZY3k5+uJeXD3lAO9jEizTwqMcOI6+C5Bd3F2cLp1d4xZS9zTQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=IAkzeUmfxHgz/2VgINWj1yIlI83MBYrk0k4MjqIlqNGSw/FEx3NwEhYMOBnf+cggpBV9NaUo4lhjednLI8N7XJPip98+6nZ8ZDOBCQ9Bgq5LyN6VTYidfDYis3ySSW5tuRNWeBBndTZPp+mVLR0znjoPfvGi72goUpmGLO5SVhA=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=H8LztDVd3J27inWrDnTlrEXv6x3LfTsaM0wDv2OXs/o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797891367734426.03147748912147;
	Mon, 21 Dec 2026 14:16:07 -0800 (PST)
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
Subject: [PATCH v2 6/9] hwmon: (it87) Take ACPI global lock on resource conflicts
Date: Mon, 21 Dec 2026 14:15:39 -0800
Message-ID: <20261221221542.12374-7-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221221542.12374-1-brian@bmak.me>
References: <20261221221542.12374-1-brian@bmak.me>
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
index 152699e01b53..32781a511c84 100644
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
@@ -3908,6 +3956,7 @@ static int it87_probe(struct platform_device *pdev)
 	data->type = sio_data->type;
 	data->smbus_bitmap = sio_data->smbus_bitmap;
 	data->ec_special_config = sio_data->ec_special_config;
+	data->acpi_lock = sio_data->acpi_lock;
 	chip = &it87_devices[sio_data->type];
 	data->features = chip->features;
 	data->reg_pwm = chip->reg_pwm;
@@ -3948,7 +3997,7 @@ static int it87_probe(struct platform_device *pdev)
 
 	mutex_init(&data->update_lock);
 
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		return err;
 
@@ -3957,7 +4006,7 @@ static int it87_probe(struct platform_device *pdev)
 	    it87_read_value(data, IT87_REG_CHIPID) != 0x90) {
 		if (data->mmio)
 			dev_err(dev, "Chip not accessible through MMIO\n");
-		smbus_enable(data);
+		it87_end_access(data);
 		return -ENODEV;
 	}
 
@@ -4029,7 +4078,7 @@ static int it87_probe(struct platform_device *pdev)
 			data->has_temp_type |= BIT(i);
 	}
 
-	smbus_enable(data);
+	it87_end_access(data);
 
 	if (!sio_data->skip_vid) {
 		data->has_vid = true;
@@ -4133,7 +4182,7 @@ static struct platform_driver it87_driver = {
 
 static int __init it87_device_add(int index, unsigned short address,
 				  phys_addr_t mmio_address,
-				  const struct it87_sio_data *sio_data)
+				  struct it87_sio_data *sio_data)
 {
 	struct platform_device *pdev;
 	struct resource res = {
@@ -4157,6 +4206,18 @@ static int __init it87_device_add(int index, unsigned short address,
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

