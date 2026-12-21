Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897363;
	b=4t2NecTjMhv9kkOm45dXSftoMNXTXaeyzhY0CQTuBJuO9PyO9PH8M6i2sv08RKklNAcW
	 ByF1qMOuv5ln7KMpOICmQyAm/P4mQnUxsqwBaPHUYF04yc+CC7Q2ZPqrc4+O+tklJI2sV
	 jsK7NP0yxbshBBv6a8CexZiyUkVYlFRNz7VZBtdVtBQJsrYVR3EFJEM3G9abELJ19opxU
	 WYYiniyhBORCQzAo+fSf3nF0WXPTDlX4CD917aYpu2r+sVDJujgKD6IPveVDSXaQ6+CjV
	 yuDJT5gmNYYvKo54RrgV3DSc3XqHGv/zsP3P+VFME39FO82CYJrdAxiQamOH3u+C4yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897363;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=64wsMltmlbLjdfP0d1tmrd7hwqEJxK8BIrNQjKMuXN4=;
	b=HEitK3q8dp7oJddqNT1B8EFlaAvYCQ4pSWCye5ig736A/2YdDw3f612mN3R4YOb7HEe6
	 vRe37bRhkJBuF1EC/Fv8hzhxitwdKon/xkXIkGokygcKGi5zlTkgmTq2tQVhyxfEmZH4t
	 g/yIwd+PjjqwpyLXhHsswn8hYLRJ6A4k2K9rD5Q7Ysk8BYoL/p/7um24F2J725h0+CrUu
	 PzwWzbjWTewzQ7XptU7Mp8fScIqNXC5NSQWCMq3qfvtCSnwwd130hS7st8HU4lrW8Qbg1
	 j1NobDXNp/ByyQeNXcaWHmdp0GaTIcUuw3vAqxXckGXOXB7rV7ylrAoDA/h5Kc5q1Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoWoZD2b;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0FB606A689
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 23:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B0FB606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GoWoZD2b
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c567aacc198so50864666b.3
        for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 15:56:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897361; x=1798502161; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=64wsMltmlbLjdfP0d1tmrd7hwqEJxK8BIrNQjKMuXN4=;
        b=GoWoZD2bDCDrN6b8Og8ie0tfqvt83g8fCAr4vi8QrVH58Y5U0l8HalIwPrkwsL/Zgu
         oan9tABzMBSVuNjQsYDPPSyhOL7DE8GA3ByGn1Dap1xajzpBFIlUhOoCJ4coqACMzA2S
         e+4GMV8BHrP5vFrEVT/W/sWfg0b0dULh//WabVWbXRjONNhMkQlOKwYFcCxUfHNCPlAt
         EnCv1BmzSzDQrrgR/wC54hJTlQR1+Q4rw6WoSYplXQy8AcIOmntLbzVxA2oOu5SgqY0u
         GCzxmArtMilYl/40bUyXgEbxT5ofEIG9j+2EMH/ygXO0Op7jeomnae0zoftUdkAzkX0U
         MPlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897361; x=1798502161;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=64wsMltmlbLjdfP0d1tmrd7hwqEJxK8BIrNQjKMuXN4=;
        b=YRMRIb2L/Po5AkziUyHP1iJRowBRK0d1Rn7oA8xzYOfmRupKE33LJWrvz1TFZGFTQt
         2JGA1ZDCodN4x07TzD6X+A6EomO5FvCcRrzo9R+maQe5n90cn+ygLYvgTpvCZXi4rSdc
         gxym/J3o1l0K6thygV/b+8Vh6zsvfwQlwf8+mss3pY+yAaVDZ8s9fVSkWblIZTEFXDVh
         QzWs1eYFwpjbByTOk1LAOk1V14u/WQn8tHS9poHmPWuTdJQYvrorZr8kNpHFAY+1Iw6o
         zrWw9CJVGNogfb+sk5e2hMie+TOT2FI//TgIvxQotUJtnf/E58TXCdjsNImmTD7iGnBC
         SBgA==
X-Forwarded-Encrypted: i=1; AL+hErFCQc8hL5twJ1F5dXeFrg3C3bWweUJlLR91GLks+32CSfAUVKc7qXbvXHxnLewBrK4kGjnXTpjZSQs2jg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEFhwbVMVASn85FN++IHTYe/Qu7xDjpuJJB8MGjNzuxud690Dk
	3SwwyJpeWDeYFC/PYnt4Ruj0d7EbHZ+GOLHzIZii9uU8maUOV5bxX81F
X-Gm-Gg: AZFdTZdHEc7HTmVgu9ebf2r2Xh89/JA9q1IW8H1cAwqDj9mvb8IraO4x2wEiYWlqgkJ
	UI9IhZVVGC9LJA83WvppL5bcroKFch/ic3lnDDVa60l8eXh5Nhsgfi+hLLu2tz9b61EGY9L/rX0
	y3CoJdu12aix/zf+yApm1U074dlPQ4PgMKrI/35QrXdxGzb9rpiZ89uZWBgFWf+rIOexo7pVJo5
	AiPWqSMv4x+r79cHhiEER6uGtCK9PEGJPbZq1V1I1pZBmKRnEhbuO6rtrRhjtoti5nqRf3d6qCG
	5xMjjPsun6bbGtlU9U8fySTNWSJjdnTZIo8XU3TLywqojkJdRAVGRLv7++E1lgHqGWXgyFiLZJt
	dsNfyD+XrntRj+zusgxKiskC7EUY8uTIP/2+ccBCGAWyKgY+l719dZq3Bd18OTfaTMHgrMeuEop
	VTcSdE5xXshXtyRLtYXvkXOFuNKHsSH0J+Uq7BrQ3wzVrbyL1VJD3axMcxKtHhh2l4Qp6jItH4G
	yhNc1k0WT+D5b9xIwvaAE4A2/eugoDLQ0GcZQtyEomnXIciFDh7RPE9TyVvJIQPNXU7WsHzHgk6
	2OOBFX+QjLFUAKz4wFHn8Rpg/A2ViFRiVpitkmElTcLvgn9BO9ckCDbEVkQvMBsBNmumW/7DfTI
	sykrU
X-Received: by 2002:a17:906:4fca:b0:c55:8b99:e60b with SMTP id a640c23a62f3a-c59ea92bb2bmr5483466b.48.1797897361382;
        Mon, 21 Dec 2026 15:56:01 -0800 (PST)
Received: from fedora (apn-37-248-216-199.dynamic.gprs.plus.pl. [37.248.216.199])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm198800066b.81.2026.12.21.15.55.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:56:00 -0800 (PST)
From: =?UTF-8?q?Piotr=20Be=C5=9Bka?= <piotr.beska.dev@gmail.com>
To: andi.shyti@kernel.org,
	jdelvare@suse.com,
	linux-i2c@vger.kernel.org
Cc: linux@roeck-us.net,
	W_Armin@gmx.de,
	matthew.bettencourt@gmail.com,
	rafael@kernel.org,
	Shyam-sundar.S-k@amd.com,
	linux-hwmon@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Piotr=20Be=C5=9Bka?= <piotr.beska.dev@gmail.com>
Subject: [PATCH 1/1] i2c: piix4: Serialize with the AMD CPM SMBus code in ACPI
Date: Tue, 22 Dec 2026 00:55:45 +0100
Message-ID: <20261221235545.25251-2-piotr.beska.dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221235545.25251-1-piotr.beska.dev@gmail.com>
References: <20261221235545.25251-1-piotr.beska.dev@gmail.com>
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

On AMD systems the firmware can access the SMBus controller from AML
behind the driver's back. AMD's CPM firmware library does this, for
example from _PS0 of the root port of a discrete USB4 controller, which
reads a GPIO expander on the same SMBus as the DIMMs. That AML claims
the same semaphore bit in SMBSLVCNT as piix4_access_sb800(), so the
semaphore does not keep the two apart, and acpi_check_region() does not
see it either, because the OperationRegion is created inside the method.

When such an access overlaps a transaction from the driver, the AML
overwrites the address and command registers in the middle of it, and
the driver reads back 0xff without any error. On an ASRock X870 Steel
Legend WiFi this happens during suspend, when usb_suspend() runtime
resumes the USB4 controller while spd5118_suspend() updates MR11 of the
DDR5 SPD hub. The page select is a read-modify-write of the page bits
only, so 0xff becomes 0xf8. The reserved bits 7:4 do not stick, but
bit 3 does, which leaves MR11 at 0x08 (2-byte addressing). That
survives a warm reboot, and the BIOS then misreads the SPD and reports
only part of the installed memory.

The CPM code serializes its own SMBus accesses with the root-scope
mutex \M408, which its byte read and write methods \M409 and \M410
acquire. Take the same mutex around each transaction of the driver.
The object names are generated, so only use the mutex if both methods
exist with the expected argument counts. If the firmware holds the mutex
for longer than a second, fail the transaction with -EBUSY.

With bpftrace on both sides, the accesses overlapped in 8 of 12
suspend/resume cycles without this change, and MR11 was corrupted after
the 12th. With it there were no overlaps in 15 of 15 cycles; the driver
had to wait for the firmware 10 times, for about 0.6 ms each.

Link: https://lore.kernel.org/linux-hwmon/77e8caab-18b4-4953-8b66-887d5a7b31b1@roeck-us.net/
Signed-off-by: Piotr Beśka <piotr.beska.dev@gmail.com>
---

Notes:
    Tested on an ASRock X870 Steel Legend WiFi (BIOS 4.70, Ryzen 7 9800X3D)
    with 7.3.10, built as a module. Applies to 7.4 as is.

 drivers/i2c/busses/i2c-piix4.c | 121 ++++++++++++++++++++++++++++++++-
 1 file changed, 119 insertions(+), 2 deletions(-)

diff --git a/drivers/i2c/busses/i2c-piix4.c b/drivers/i2c/busses/i2c-piix4.c
index 7b6a4e201..092b38016 100644
--- a/drivers/i2c/busses/i2c-piix4.c
+++ b/drivers/i2c/busses/i2c-piix4.c
@@ -147,6 +147,21 @@ static const char *piix4_main_port_names_sb800[PIIX4_MAX_ADAPTERS] = {
 };
 static const char *piix4_aux_port_name_sb800 = " port 1";
 
+/*
+ * AMD's CPM firmware library accesses the SMBus controller from AML, for
+ * example from the _PS0 method of a USB4 root port. It claims the same
+ * semaphore bit in SMBSLVCNT as this driver does, so the semaphore does not
+ * keep the two apart. The AML side serializes itself with the mutex \M408,
+ * so take it around each transaction as well.
+ */
+#define PIIX4_CPM_MUTEX_PATH		"\\M408"
+#define PIIX4_CPM_READ_BYTE_PATH	"\\M409"
+#define PIIX4_CPM_WRITE_BYTE_PATH	"\\M410"
+#define PIIX4_CPM_MUTEX_TIMEOUT_MS	1000
+
+/* NULL if the firmware does not contain the CPM SMBus code */
+static acpi_handle piix4_cpm_mutex;
+
 struct i2c_piix4_adapdata {
 	unsigned short smba;
 
@@ -769,6 +784,93 @@ int piix4_sb800_port_sel(u8 port, struct sb800_mmio_cfg *mmio_cfg)
 }
 EXPORT_SYMBOL_NS_GPL(piix4_sb800_port_sel, "PIIX4_SMBUS");
 
+static bool piix4_is_acpi_method(const char *path, u8 param_count)
+{
+	struct acpi_device_info *info;
+	acpi_handle handle;
+	bool match;
+
+	if (ACPI_FAILURE(acpi_get_handle(NULL, path, &handle)))
+		return false;
+
+	if (ACPI_FAILURE(acpi_get_object_info(handle, &info)))
+		return false;
+
+	match = info->type == ACPI_TYPE_METHOD &&
+		info->param_count == param_count;
+	kfree(info);
+
+	return match;
+}
+
+/*
+ * The object names are generated, so check that the mutex comes together with
+ * the SMBus byte read and write methods it protects before relying on it.
+ */
+static acpi_handle piix4_find_cpm_mutex(void)
+{
+	acpi_object_type type;
+	acpi_handle handle;
+
+	if (ACPI_FAILURE(acpi_get_handle(NULL, PIIX4_CPM_MUTEX_PATH, &handle)))
+		return NULL;
+
+	if (ACPI_FAILURE(acpi_get_type(handle, &type)) ||
+	    type != ACPI_TYPE_MUTEX)
+		return NULL;
+
+	if (!piix4_is_acpi_method(PIIX4_CPM_READ_BYTE_PATH, 3) ||
+	    !piix4_is_acpi_method(PIIX4_CPM_WRITE_BYTE_PATH, 4))
+		return NULL;
+
+	return handle;
+}
+
+static int piix4_cpm_lock(struct i2c_adapter *adap)
+{
+	acpi_status status;
+
+	if (!piix4_cpm_mutex)
+		return 0;
+
+	status = acpi_acquire_mutex(piix4_cpm_mutex, NULL,
+				    PIIX4_CPM_MUTEX_TIMEOUT_MS);
+	if (ACPI_FAILURE(status)) {
+		dev_warn_ratelimited(&adap->dev,
+				     "SMBus is in use by the firmware\n");
+		return -EBUSY;
+	}
+
+	return 0;
+}
+
+static void piix4_cpm_unlock(void)
+{
+	if (piix4_cpm_mutex)
+		acpi_release_mutex(piix4_cpm_mutex, NULL);
+}
+
+/*
+ * The CPM code takes the same mutex for the auxiliary SMBus, so lock around
+ * plain piix4_access() as well. Without the mutex this is a no-op.
+ */
+static s32 piix4_access_locked(struct i2c_adapter *adap, u16 addr,
+			       unsigned short flags, char read_write,
+			       u8 command, int size, union i2c_smbus_data *data)
+{
+	int retval;
+
+	retval = piix4_cpm_lock(adap);
+	if (retval)
+		return retval;
+
+	retval = piix4_access(adap, addr, flags, read_write, command, size,
+			      data);
+	piix4_cpm_unlock();
+
+	return retval;
+}
+
 /*
  * Handles access to multiple SMBus ports on the SB800.
  * The port is selected by bits 2:1 of the smb_en register (0x2c).
@@ -792,6 +894,11 @@ static s32 piix4_access_sb800(struct i2c_adapter *adap, u16 addr,
 	if (retval)
 		return retval;
 
+	/* Keep the firmware's AML code off the SMBus */
+	retval = piix4_cpm_lock(adap);
+	if (retval)
+		goto release;
+
 	/* Request the SMBUS semaphore, avoid conflicts with the IMC */
 	smbslvcnt  = inb_p(SMBSLVCNT);
 	do {
@@ -807,7 +914,7 @@ static s32 piix4_access_sb800(struct i2c_adapter *adap, u16 addr,
 	/* SMBus is still owned by the IMC, we give up */
 	if (!retries) {
 		retval = -EBUSY;
-		goto release;
+		goto unlock;
 	}
 
 	/*
@@ -858,6 +965,8 @@ static s32 piix4_access_sb800(struct i2c_adapter *adap, u16 addr,
 	if ((size == I2C_SMBUS_BLOCK_DATA) && adapdata->notify_imc)
 		piix4_imc_wakeup();
 
+unlock:
+	piix4_cpm_unlock();
 release:
 	piix4_sb800_region_release(&adap->dev, &adapdata->mmio_cfg);
 	return retval;
@@ -871,7 +980,7 @@ static u32 piix4_func(struct i2c_adapter *adapter)
 }
 
 static const struct i2c_algorithm smbus_algorithm = {
-	.smbus_xfer	= piix4_access,
+	.smbus_xfer	= piix4_access_locked,
 	.functionality	= piix4_func,
 };
 
@@ -1037,6 +1146,14 @@ static int piix4_probe(struct pci_dev *dev, const struct pci_device_id *id)
 		bool notify_imc = false;
 		is_sb800 = true;
 
+		/* Must be set before the adapters are used */
+		if (dev->vendor == PCI_VENDOR_ID_AMD)
+			piix4_cpm_mutex = piix4_find_cpm_mutex();
+		if (piix4_cpm_mutex)
+			dev_info(&dev->dev,
+				 "Sharing the SMBus with the firmware using ACPI mutex %s\n",
+				 PIIX4_CPM_MUTEX_PATH);
+
 		if ((dev->vendor == PCI_VENDOR_ID_AMD ||
 		     dev->vendor == PCI_VENDOR_ID_HYGON) &&
 		    dev->device == PCI_DEVICE_ID_AMD_KERNCZ_SMBUS) {
-- 
2.43.0

