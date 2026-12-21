Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845726;
	b=Awit/Uu4HKE68rk0VoJ9R5quup0ELyU8bpNy3IMQAGeWlKmEt1lvsfvHj4SQtz/IXnkQ
	 fgOxYjIQLWBL0l8ZOImLRcknPg9hxZ5dUuUS/UGN5oh4chzOleW4gBpBG9x2IGsepUc6a
	 6yc5f4duH8OMDXJ97C5LGvtyz9kaTde3xv1xZMcDT1MACN/uhusuTXgd4ct4lJgTtQt1e
	 b0ZrfjkSiR6FdLHBSE/DJf5mHHWjb+Q5uQA2QS64NEFQxnZHzBtHgNpsUyf5e+hJRl298
	 hTrfiEMjBh30G7C607HSB5FP+7LgmALjDp6tETImnBWx/cxJNohpApmOMYC6y4Tb50Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845726;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=pkUdCFb2Wzj9ApXSNYxQZmVO+iXh4V4cLa7Lp3goeIY=;
	b=oBezIugSjjBbXFtg2lonlE4hT8HzTRKHFf/pT+V9v1KeS0PksPOaiqICmO09mLWS7kQS
	 LzVJ3wDAiK91HMmZd8yX7R5ASSey5+e/bpN/Y2NQWkCDgbx6+efDRS0lNSuwtSE2Q+yQz
	 W2nLznqaMTppcvnpH9AUpcJJUFFdQFVOmqO1h1xh4b7gaJRMtNlp8xquPEHbtxK1XYI/d
	 xu0uzB7qHtY1bXYdzgewmvnNVp1TG8dueCzcjM835REnuxbow1Y+YvQb//dkz/MJnOAIP
	 WTStjqo23GiJGPbXQRWXAjY3p9YOA10v7mZIyp27nfYaMhc2y/t8Y0MKpjk+KwrwCXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=LcwTMXVq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C95CD606A31A;
	Mon, 21 Dec 2026 09:35:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C95CD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=LcwTMXVq
ARC-Seal: i=1; a=rsa-sha256; t=1797845385; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=bBPLQzRruZpOb8OjdmvboEzZrDaAPzQqdbgRo6h6SSxdSdJ6+hqNQMsqdW67G9l2yGRR+U7Poqtw7MkbbpsbvVle+0eyIBKH1r8MEx6SlPcbYC23WPM6Ay12b7JZsAy3RT+hxktVt14v+KEecSt4NHfwUatzyN9c/S+iTcoCAhk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797845385; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pkUdCFb2Wzj9ApXSNYxQZmVO+iXh4V4cLa7Lp3goeIY=; 
	b=Nvd4I1lAXf5KZRhDctnK9VfThGGSZrsxYyfzvJJNrLit9vqIepAx6gHLtBX5szxNmA96c6c+aR7bGjso8Ox/+PgaUk0ck4/353nCa5XwA27M35KFR08j+wJjPfhy2pCLORLJB9QaUbLh7QJcaxTPhJeEo3eSC3CvDxnuY0uOddk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=LcwTMXVqqlte11lvo5NYNvaIOyWAMaizS88aFLY3Ycmo+nzNnukwk5/fdtVnY7idgpEWnof0tRmT2DiaqTDOclYUAUAStX6a+I9X0DB4Xsu87LnRwoyWdhAR5U/V0JgMdrVqvlga1KbRiJGNE2ujNdZwXllXaqlvtLVDply1sCI=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=pkUdCFb2Wzj9ApXSNYxQZmVO+iXh4V4cLa7Lp3goeIY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797845384147740.9468234851181;
	Mon, 21 Dec 2026 01:29:44 -0800 (PST)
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
Subject: [PATCH 6/9] hwmon: (it87) Take ACPI global lock on resource conflicts
Date: Mon, 21 Dec 2026 01:28:26 -0800
Message-ID: <20261221092829.1053733-7-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221092829.1053733-1-brian@bmak.me>
References: <20261221092829.1053733-1-brian@bmak.me>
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
user sets ignore_resource_conflict=1. The ports are an index/data register
pair. Nothing prevents ACPI from changing the index register between the
two port accesses of the driver, or the other way around, and either side
can end up accessing the wrong register.

ACPI tables can request that the ACPI global lock is held while a field is
accessed. The tables of the Gigabyte Z890 AORUS ELITE WIFI7 do this for the
fields behind the index/data register pair:

  Field (SIO1, ByteAcc, Lock, WriteAsZeros)
  IndexField (SIO2, SIO3, ByteAcc, Lock, Preserve)

Take the ACPI global lock while accessing the chip if there is a conflict
on the I/O ports. Hold it for a complete update or attribute write, which
also covers read-modify-write sequences in the driver. Return an error if
the lock cannot be acquired.

This was tested on the board above by reading the chip through this driver
and through gigabyte-wmi at the same time for 30 seconds, with the update
interval of this driver reduced to 5 ms to provoke collisions. There were
more than 77,000 wrong values without the lock, and none with it. When
writing limits, offsets, and beep settings through this driver instead,
there were more than 92,000 wrong values without the lock, and none with
it.

This does not help if the ACPI code does not take the lock, so continue not
to use the I/O ports by default if there is a conflict.

Signed-off-by: Brian Mak <brian@bmak.me>
---
 Documentation/hwmon/it87.rst |  3 ++
 drivers/hwmon/it87.c         | 84 +++++++++++++++++++++++++++++++-----
 2 files changed, 77 insertions(+), 10 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index e309ed288801..28fec9f24d7a 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -251,6 +251,9 @@ Module Parameters
   Note: This is inherently risky since it means that both ACPI and this driver
   may access the chip at the same time. This can result in race conditions and,
   worst case, result in unexpected system reboots.
+  If there is a conflict on the I/O ports, the driver takes the ACPI global lock
+  while it accesses the chip. This only prevents race conditions if the ACPI
+  code takes the lock as well, which depends on the system.
 
 * mmio int
 
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 2593f86be676..1defe216e7e2 100644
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
@@ -1005,9 +1011,62 @@ static int smbus_enable(struct it87_data *data)
 	return 0;
 }
 
+#ifdef CONFIG_ACPI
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
+#else
+static int it87_acpi_lock(struct it87_data *data)
+{
+	return 0;
+}
+
+static void it87_acpi_unlock(struct it87_data *data)
+{
+}
+#endif
+
 /*
+ * Prevent ACPI and SMBus from accessing the chip.
  * Must be called with data->update_lock held, except during initialization.
- * Must be called with SMBus accesses disabled.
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
+/*
+ * Must be called with data->update_lock held, except during initialization.
+ * Must be called between it87_start_access() and it87_end_access().
  * We ignore the IT87 BUSY flag at this moment - it could lead to deadlocks,
  * would slow down the IT87 access and should not be necessary.
  */
@@ -1022,7 +1081,7 @@ static int it87_read_value(struct it87_data *data, u8 reg)
 
 /*
  * Must be called with data->update_lock held, except during initialization.
- * Must be called with SMBus accesses disabled.
+ * Must be called between it87_start_access() and it87_end_access().
  * We ignore the IT87 BUSY flag at this moment - it could lead to deadlocks,
  * would slow down the IT87 access and should not be necessary.
  */
@@ -1108,7 +1167,7 @@ static int it87_lock(struct it87_data *data)
 	int err;
 
 	mutex_lock(&data->update_lock);
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		mutex_unlock(&data->update_lock);
 	return err;
@@ -1116,7 +1175,7 @@ static int it87_lock(struct it87_data *data)
 
 static void it87_unlock(struct it87_data *data)
 {
-	smbus_enable(data);
+	it87_end_access(data);
 	mutex_unlock(&data->update_lock);
 }
 
@@ -1131,7 +1190,7 @@ static struct it87_data *it87_update_device(struct device *dev)
 
 	if (time_after64(get_jiffies_64(), data->last_updated + HZ + HZ / 2) ||
 	    !data->valid) {
-		err = smbus_disable(data);
+		err = it87_start_access(data);
 		if (err) {
 			ret = ERR_PTR(err);
 			goto unlock;
@@ -1238,7 +1297,7 @@ static struct it87_data *it87_update_device(struct device *dev)
 		}
 		data->last_updated = get_jiffies_64();
 		data->valid = true;
-		smbus_enable(data);
+		it87_end_access(data);
 	}
 unlock:
 	mutex_unlock(&data->update_lock);
@@ -3886,6 +3945,7 @@ static int it87_probe(struct platform_device *pdev)
 	data->type = sio_data->type;
 	data->smbus_bitmap = sio_data->smbus_bitmap;
 	data->ec_special_config = sio_data->ec_special_config;
+	data->acpi_lock = sio_data->acpi_lock;
 	chip = &it87_devices[sio_data->type];
 	data->features = chip->features;
 	data->reg_pwm = chip->reg_pwm;
@@ -3926,7 +3986,7 @@ static int it87_probe(struct platform_device *pdev)
 
 	mutex_init(&data->update_lock);
 
-	err = smbus_disable(data);
+	err = it87_start_access(data);
 	if (err)
 		return err;
 
@@ -3935,7 +3995,7 @@ static int it87_probe(struct platform_device *pdev)
 	    it87_read_value(data, IT87_REG_CHIPID) != 0x90) {
 		if (data->mmio)
 			dev_err(dev, "Chip not accessible through MMIO\n");
-		smbus_enable(data);
+		it87_end_access(data);
 		return -ENODEV;
 	}
 
@@ -4007,7 +4067,7 @@ static int it87_probe(struct platform_device *pdev)
 			data->has_temp_type |= BIT(i);
 	}
 
-	smbus_enable(data);
+	it87_end_access(data);
 
 	if (!sio_data->skip_vid) {
 		data->has_vid = true;
@@ -4111,7 +4171,7 @@ static struct platform_driver it87_driver = {
 
 static int __init it87_device_add(int index, unsigned short address,
 				  phys_addr_t mmio_address,
-				  const struct it87_sio_data *sio_data)
+				  struct it87_sio_data *sio_data)
 {
 	struct platform_device *pdev;
 	struct resource res = {
@@ -4133,6 +4193,10 @@ static int __init it87_device_add(int index, unsigned short address,
 	if (err) {
 		if (!ignore_resource_conflict)
 			return err;
+		if (!mmio_address) {
+			pr_info("Using ACPI global lock to access I/O ports\n");
+			sio_data->acpi_lock = true;
+		}
 	}
 
 	pdev = platform_device_alloc(DRVNAME, address);
-- 
2.56.1

