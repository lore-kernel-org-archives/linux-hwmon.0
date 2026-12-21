Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797891567;
	b=GT8pW7GIuuuK2LO+UZX0vzMGTwPdr10TYSDiJhBVyMwqeYQt8bGrbz0X1/tdBLN+osFA
	 0YmfvimeZ+9HDoioC9vbub4FwciDr3nhunr+//riaLn8jQHktY0SN6at8fMKu+Auvy6iu
	 DI5auOibj+iSsK4WWtzj0AjQA4iWWw2hlafBZsj+SHJH7wAeq6HCtkusPaKY0wE/5v2QB
	 hBHDwj0rMt/HYDhyV/m9OEjgbTRh/pHaZoiW6Zx8DP4ahsFNhCzk1pr30BCjpoSLTFfa7
	 vHgzV7vlqtROJ5Wbaas7x+iiNbeW9/TT4eUP78yEEpVhqWTFV56sqqYa2NBUskdJGCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891567;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-ZohoMailClient;
	bh=fXpbUP6WnxMqwdT4hzovEdO7qFwthJwoG5VqewcJu98=;
	b=PaG3fkGLnK/Xnk9DcI6ji7SCf8JbPxuf9VoPRQG1m4tud9wk57Xr0XNRnV8r/zVY0Oin
	 h5iJIXAM0ZZKHYepXgftgH95t7VaSUDt7ewTY60XWWeWbN8mmveLCpjHORZjWGDiw3xC1
	 fXeuc0ztBCiG6DhImS47PX7pHxFFpeoGOsixkELykFyTR6rxe8IMNqAp8dY5eOXg0nZU0
	 Qzeq/dT7VQNGwH/nyRiJkrz2OTPw4lKIrj9UxnSUKaty4Bj+gHrhsg3PlVI+ksRtzDrlA
	 G1DMa7qiNAYi06eXItM/FAb2d8Dfk4wHbxljPj9USmlUdCurqC40eKHQDaqk9tZPx2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=HgDlaU4l;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.119
Received: from sender6-pp-f119.zoho.com (sender6-pp-f119.zoho.com [165.173.180.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA3A606A33B;
	Mon, 21 Dec 2026 22:19:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BA3A606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=HgDlaU4l
ARC-Seal: i=1; a=rsa-sha256; t=1797891369; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=LayGIwoC0H2M6Mxol2/aT5IUgAEhFOfux19curldSfv6N3P7gmgkyr8elQfPV9UfA1GA5L7XVqmWAnRh+a9i80VMRhY12jTxElLlvGUFoTOf6HICMMRqIuAsddf5f/MnwbQY+zFAVkJN1fnFXyjqZ5SXN47GCd6eSRq2M7Z+kFU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797891369; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fXpbUP6WnxMqwdT4hzovEdO7qFwthJwoG5VqewcJu98=; 
	b=UVtPux1laGvqpZoZ3nA6yJekQ8/FZLJVEG0IlfXycUxeN3PvaNy0AMOVxtFbvzceS4rCQT2uwhfBVK/b8993HEW5eIOekTamEPU5DLYELMxk+XaThAtW59YMG2PiRAnyzdIYCkLK+Ljf0EKMPxTpcRTSgfT22uzgErXoCNUghA0=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=HgDlaU4ly+O+dAosXt65jWab6kIubCNAlUglyy1XnIPXjz6EvodZ3JLbRV70yd90eT3sSwfyi8Km7f29y4CmJJ7uX+HRv3AETkQOjWnwGLPGlExaY0CeMXUsKeZK0Sy0+JSs4kPpI+0Ii374K2ZG8zEz+L/5bQu80M9vJoTcnUU=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=fXpbUP6WnxMqwdT4hzovEdO7qFwthJwoG5VqewcJu98=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797891367111897.7082983476201;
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
Subject: [PATCH v2 5/9] hwmon: (it87) Add MMIO support for IT8696E
Date: Mon, 21 Dec 2026 14:15:38 -0800
Message-ID: <20261221221542.12374-6-brian@bmak.me>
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

The I/O ports of the hardware monitor are an index/data register pair. On
Gigabyte boards such as the Z890 AORUS ELITE WIFI7, the ACPI tables declare
an operation region for the same port pair:

  Name (SIOG, 0x0A45)
  OperationRegion (SIO1, SystemIO, SIOG, 0x02)

The gigabyte-wmi driver reads the temperature sensors through this region.
If the it87 driver is loaded with ignore_resource_conflict=1, both can
access the index register at the same time, and either side can end up
accessing the wrong register.

The IT8696E can also map its registers into memory. There is no shared
index register in this case, and the I/O ports are not needed. Add support
for it. The BIOS configures the address, which can be read from global
Super I/O configuration register 0x24.

Request either the memory window or the I/O ports, but not both. As in the
out-of-tree driver, do not disable SMBus accesses when using MMIO.

There is no datasheet for the chip, so by default only use MMIO if ACPI
claims the I/O ports and the BIOS enabled MMIO. The I/O ports cannot be
used safely in this case, and the driver would otherwise refuse to load.
Keep using the ports if there is no conflict, or if the user set
ignore_resource_conflict=1. Check for the conflict with
acpi_check_address_range(). Unlike acpi_check_resource_conflict(), it does
not log a warning, and it also reports the conflict with
acpi_enforce_resources=lax or no, where the I/O ports have the same
problem.

Add a module parameter to select this:

- mmio=-1: Use MMIO if ACPI claims the I/O ports, unless
  ignore_resource_conflict=1 is set (default)
- mmio=0: Never use MMIO
- mmio=1: Use MMIO whenever the BIOS enabled it, on any chip

Only the IT8696E is enabled for now, so mmio=-1 is the same as mmio=0 on
other chips. Support can be extended to other chips as it is verified on
each of them. Until then, mmio=1 allows users to try it. It has to be
supported by the chip, which the driver cannot know in this case. It only
checks the configuration and chip ID registers through MMIO before it
writes to the chip.

This is based on the MMIO support which Guenter Roeck wrote for the
out-of-tree version of this driver [1] [2] [3].

[1] https://github.com/frankcrawford/it87/commit/851a92d07470
[2] https://github.com/frankcrawford/it87/commit/68a88d99b78a
[3] https://github.com/frankcrawford/it87/commit/d86efa30a3e7

Signed-off-by: Brian Mak <brian@bmak.me>
---
 Documentation/hwmon/it87.rst |  19 ++++-
 drivers/hwmon/it87.c         | 141 ++++++++++++++++++++++++++++++-----
 2 files changed, 140 insertions(+), 20 deletions(-)

diff --git a/Documentation/hwmon/it87.rst b/Documentation/hwmon/it87.rst
index 452effc2d6f2..1fde64264259 100644
--- a/Documentation/hwmon/it87.rst
+++ b/Documentation/hwmon/it87.rst
@@ -252,13 +252,28 @@ Module Parameters
   may access the chip at the same time. This can result in race conditions and,
   worst case, result in unexpected system reboots.
 
+* mmio int
+
+  Selects if the chip is accessed through memory mapped I/O instead of I/O
+  ports. This requires that the chip supports it and that the BIOS has enabled
+  it.
+
+  * -1 (default): Use memory mapped I/O if ACPI claims the I/O ports of the
+    chip, unless ignore_resource_conflict is set. This only applies to IT8696E.
+    It is the same as 0 for all other chips.
+  * 0: Never use memory mapped I/O.
+  * 1: Use memory mapped I/O whenever the BIOS has enabled it. This applies to
+    all chips in the system, and has to be supported by each of them. The driver
+    can fail to load otherwise.
+
 
 Hardware Interfaces
 -------------------
 
 All the chips supported by this driver are LPC Super-I/O chips, accessed
-through the LPC bus (ISA-like I/O ports). The IT8712F additionally has an
-SMBus interface to the hardware monitoring functions. This driver no
+through the LPC bus (ISA-like I/O ports). The IT8696E can also be accessed
+through memory mapped I/O, see the mmio parameter. The IT8712F additionally
+has an SMBus interface to the hardware monitoring functions. This driver no
 longer supports this interface though, as it is slower and less reliable
 than the ISA access, and was only available on a small number of
 motherboard models.
diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index 4cc2806777ec..152699e01b53 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -175,6 +175,9 @@ static inline void superio_exit(int ioreg, bool noexit)
 #define IT8696E_DEVID 0x8696
 #define IT87952E_DEVID 0x8695
 
+/* Global configuration registers */
+#define IT87_EC_HWM_MIO_REG	0x24	/* MMIO configuration register */
+
 /* Logical device 4 (Environmental Monitor) registers */
 #define IT87_ACT_REG	0x30
 #define IT87_BASE_REG	0x60
@@ -199,6 +202,12 @@ static unsigned int force_id_cnt;
 /* ACPI resource conflicts are ignored if this parameter is set to 1 */
 static bool ignore_resource_conflict;
 
+/*
+ * MMIO use: -1 if ACPI claims the I/O ports, only on chips with FEAT_MMIO,
+ * 0 never, 1 whenever the BIOS enabled it, on all chips
+ */
+static int mmio = -1;
+
 /* Update battery voltage after every reading if true */
 static bool update_vbat;
 
@@ -216,6 +225,9 @@ static bool fix_pwm_polarity;
 /* Offset of EC registers from ISA base address */
 #define IT87_EC_OFFSET 5
 
+/* Size of the MMIO register window */
+#define IT87_MMIO_EXTENT 0x400
+
 /* Where are the ISA address/data registers relative to the EC base address */
 #define IT87_ADDR_REG_OFFSET 0
 #define IT87_DATA_REG_OFFSET 1
@@ -343,6 +355,7 @@ struct it87_devices {
 #define FEAT_FANCTL_ONOFF	BIT(23)	/* chip has FAN_CTL ON/OFF */
 #define FEAT_NEW_TEMPMAP	BIT(24)	/* PWM uses extended temp map */
 #define FEAT_11MV_ADC		BIT(25)
+#define FEAT_MMIO		BIT(26)	/* Chip supports MMIO */
 
 static const struct it87_devices it87_devices[] = {
 	[it87] = {
@@ -609,7 +622,7 @@ static const struct it87_devices it87_devices[] = {
 		.features = FEAT_NEWER_AUTOPWM | FEAT_12MV_ADC | FEAT_16BIT_FANS
 		  | FEAT_TEMP_OFFSET | FEAT_SIX_FANS | FEAT_IN7_INTERNAL
 		  | FEAT_SIX_PWM | FEAT_PWM_FREQ2 | FEAT_SIX_TEMP | FEAT_AVCC3
-		  | FEAT_NEW_TEMPMAP,
+		  | FEAT_NEW_TEMPMAP | FEAT_MMIO,
 		.reg_pwm = IT87_REG_PWM,
 		.num_temp_map = 7,
 		.smbus_bitmap = BIT(1) | BIT(2),
@@ -666,6 +679,7 @@ static const struct it87_devices it87_devices[] = {
 						     FEAT_11MV_ADC))
 #define has_fanctl_onoff(data)	((data)->features & FEAT_FANCTL_ONOFF)
 #define has_new_tempmap(data)	((data)->features & FEAT_NEW_TEMPMAP)
+#define has_mmio(data)		((data)->features & FEAT_MMIO)
 
 struct it87_sio_data {
 	int sioaddr;
@@ -704,6 +718,7 @@ struct it87_data {
 	u8 ec_special_config;	/* EC special config register restore value */
 
 	unsigned short addr;
+	void __iomem *mmio;	/* Remapped MMIO address if used */
 	const char *name;
 	struct mutex update_lock;
 	bool valid;		/* true if following fields are valid */
@@ -1007,6 +1022,9 @@ static int smbus_enable(struct it87_data *data)
  */
 static int it87_read_value(struct it87_data *data, u8 reg)
 {
+	if (data->mmio)
+		return readb(data->mmio + reg);
+
 	outb_p(reg, data->addr + IT87_ADDR_REG_OFFSET);
 	return inb_p(data->addr + IT87_DATA_REG_OFFSET);
 }
@@ -1019,6 +1037,11 @@ static int it87_read_value(struct it87_data *data, u8 reg)
  */
 static void it87_write_value(struct it87_data *data, u8 reg, u8 value)
 {
+	if (data->mmio) {
+		writeb(value, data->mmio + reg);
+		return;
+	}
+
 	outb_p(reg, data->addr + IT87_ADDR_REG_OFFSET);
 	outb_p(value, data->addr + IT87_DATA_REG_OFFSET);
 }
@@ -2944,6 +2967,52 @@ static const struct attribute_group it87_group_auto_pwm = {
 	.is_visible = it87_auto_pwm_is_visible,
 };
 
+/* Check whether ACPI claims the I/O ports */
+static bool __init it87_acpi_claims_ports(unsigned short address)
+{
+	return acpi_check_address_range(ACPI_ADR_SPACE_SYSTEM_IO,
+					address + IT87_EC_OFFSET,
+					IT87_EC_EXTENT, 0);
+}
+
+/*
+ * Return the MMIO address to use, or 0 to use the I/O ports.
+ *
+ * This does not apply to all chips. IT8790E, IT8792E, and IT87952E reportedly
+ * use a different interface and other address registers for MMIO. With
+ * mmio=1, FEAT_MMIO is not checked, and the user has to know that the chip
+ * supports it.
+ */
+static phys_addr_t __init it87_find_mmio(int sioaddr, unsigned short address,
+					 const struct it87_devices *config)
+{
+	u8 reg;
+
+	if (mmio != 1 && mmio != -1)
+		return 0;
+	if (mmio == -1 && !has_mmio(config))
+		return 0;
+
+	/* Bit 5 is set if the BIOS enabled MMIO */
+	reg = superio_inb(sioaddr, IT87_EC_HWM_MIO_REG);
+	if (!(reg & BIT(5)))
+		return 0;
+
+	/* With mmio=-1, only use MMIO if ACPI claims the I/O ports */
+	if (mmio == -1) {
+		if (ignore_resource_conflict)
+			return 0;
+		if (!it87_acpi_claims_ports(address))
+			return 0;
+	}
+
+	/*
+	 * Bits 3-0 of the register are bits 27-24 of the address, and bits 7-6
+	 * of the register are bits 21-20 of the address.
+	 */
+	return 0xf0000000 + ((reg & 0x0f) << 24) + ((reg & 0xc0) << 14);
+}
+
 /*
  * Original explanation:
  * On various Gigabyte AM4 boards (AB350, AX370), the second Super-IO chip
@@ -2967,6 +3036,7 @@ static const struct attribute_group it87_group_auto_pwm = {
  */
 /* SuperIO detection - will change isa_address if a chip is found */
 static int __init it87_find(int sioaddr, unsigned short *address,
+			    phys_addr_t *mmio_address,
 			    struct it87_sio_data *sio_data, int chip_cnt)
 {
 	int err;
@@ -3118,9 +3188,18 @@ static int __init it87_find(int sioaddr, unsigned short *address,
 	err = 0;
 	sio_data->sioaddr = sioaddr;
 	sio_data->revision = superio_inb(sioaddr, DEVREV) & 0x0f;
-	pr_info("Found %s chip at 0x%x, revision %d\n",
-		it87_devices[sio_data->type].model,
-		*address, sio_data->revision);
+
+	*mmio_address = it87_find_mmio(sioaddr, *address, config);
+	if (*mmio_address)
+		pr_info("Found %s chip at 0x%x [MMIO at %pa], revision %d\n",
+			it87_devices[sio_data->type].model, *address,
+			mmio_address, sio_data->revision);
+	else
+		pr_info("Found %s chip at 0x%x, revision %d\n",
+			it87_devices[sio_data->type].model,
+			*address, sio_data->revision);
+	if (mmio == 1 && !*mmio_address)
+		pr_info("MMIO not supported or not enabled by BIOS\n");
 
 	/* in7 (VSB or VCCH5V) is always internal on some chips */
 	if (has_in7_internal(config))
@@ -3561,7 +3640,8 @@ static int __init it87_find(int sioaddr, unsigned short *address,
 	if (dmi_data)
 		sio_data->skip_pwm |= dmi_data->skip_pwm;
 
-	if (config->smbus_bitmap) {
+	/* Keep SMBus enabled if MMIO is used */
+	if (config->smbus_bitmap && !*mmio_address) {
 		u8 reg;
 
 		superio_select(sioaddr, PME);
@@ -3794,6 +3874,7 @@ static int it87_probe(struct platform_device *pdev)
 {
 	struct it87_data *data;
 	struct resource *res;
+	void __iomem *mmio_base = NULL;
 	struct device *dev = &pdev->dev;
 	struct it87_sio_data *sio_data = dev_get_platdata(dev);
 	const struct it87_devices *chip;
@@ -3801,20 +3882,28 @@ static int it87_probe(struct platform_device *pdev)
 	struct device *hwmon_dev;
 	int err, i;
 
-	res = platform_get_resource(pdev, IORESOURCE_IO, 0);
-	if (!devm_request_region(&pdev->dev, res->start, IT87_EC_EXTENT,
-				 DRVNAME)) {
-		dev_err(dev, "Failed to request region 0x%lx-0x%lx\n",
-			(unsigned long)res->start,
-			(unsigned long)(res->start + IT87_EC_EXTENT - 1));
-		return -EBUSY;
+	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
+	if (res) {
+		mmio_base = devm_ioremap_resource(dev, res);
+		if (IS_ERR(mmio_base))
+			return PTR_ERR(mmio_base);
+	} else {
+		res = platform_get_resource(pdev, IORESOURCE_IO, 0);
+		if (!devm_request_region(dev, res->start, IT87_EC_EXTENT,
+					 DRVNAME)) {
+			dev_err(dev, "Failed to request region %pR\n", res);
+			return -EBUSY;
+		}
 	}
 
 	data = devm_kzalloc_obj(&pdev->dev, struct it87_data);
 	if (!data)
 		return -ENOMEM;
 
-	data->addr = res->start;
+	if (mmio_base)
+		data->mmio = mmio_base;
+	else
+		data->addr = res->start;
 	data->sioaddr = sio_data->sioaddr;
 	data->type = sio_data->type;
 	data->smbus_bitmap = sio_data->smbus_bitmap;
@@ -3866,6 +3955,8 @@ static int it87_probe(struct platform_device *pdev)
 	/* Now, we do the remaining detection. */
 	if ((it87_read_value(data, IT87_REG_CONFIG) & 0x80) ||
 	    it87_read_value(data, IT87_REG_CHIPID) != 0x90) {
+		if (data->mmio)
+			dev_err(dev, "Chip not accessible through MMIO\n");
 		smbus_enable(data);
 		return -ENODEV;
 	}
@@ -4041,17 +4132,25 @@ static struct platform_driver it87_driver = {
 };
 
 static int __init it87_device_add(int index, unsigned short address,
+				  phys_addr_t mmio_address,
 				  const struct it87_sio_data *sio_data)
 {
 	struct platform_device *pdev;
 	struct resource res = {
-		.start	= address + IT87_EC_OFFSET,
-		.end	= address + IT87_EC_OFFSET + IT87_EC_EXTENT - 1,
 		.name	= DRVNAME,
-		.flags	= IORESOURCE_IO,
 	};
 	int err;
 
+	if (mmio_address) {
+		res.start = mmio_address;
+		res.end = mmio_address + IT87_MMIO_EXTENT - 1;
+		res.flags = IORESOURCE_MEM;
+	} else {
+		res.start = address + IT87_EC_OFFSET;
+		res.end = address + IT87_EC_OFFSET + IT87_EC_EXTENT - 1;
+		res.flags = IORESOURCE_IO;
+	}
+
 	err = acpi_check_resource_conflict(&res);
 	if (err) {
 		if (!ignore_resource_conflict)
@@ -4134,6 +4233,7 @@ static int __init sm_it87_init(void)
 	int sioaddr[2] = { REG_2E, REG_4E };
 	struct it87_sio_data sio_data;
 	unsigned short isa_address[2];
+	phys_addr_t mmio_address;
 	bool found = false;
 	int i, err;
 
@@ -4146,7 +4246,8 @@ static int __init sm_it87_init(void)
 	for (i = 0; i < ARRAY_SIZE(sioaddr); i++) {
 		memset(&sio_data, 0, sizeof(struct it87_sio_data));
 		isa_address[i] = 0;
-		err = it87_find(sioaddr[i], &isa_address[i], &sio_data, i);
+		err = it87_find(sioaddr[i], &isa_address[i], &mmio_address,
+				&sio_data, i);
 		if (err || isa_address[i] == 0)
 			continue;
 		/*
@@ -4156,7 +4257,8 @@ static int __init sm_it87_init(void)
 		if (i && isa_address[i] == isa_address[0])
 			break;
 
-		err = it87_device_add(i, isa_address[i], &sio_data);
+		err = it87_device_add(i, isa_address[i], mmio_address,
+				      &sio_data);
 		if (err)
 			goto exit_dev_unregister;
 
@@ -4201,6 +4303,9 @@ MODULE_PARM_DESC(force_id, "Override one or more detected device ID(s)");
 module_param(ignore_resource_conflict, bool, 0);
 MODULE_PARM_DESC(ignore_resource_conflict, "Ignore ACPI resource conflict");
 
+module_param(mmio, int, 0);
+MODULE_PARM_DESC(mmio, "Use MMIO (-1=if ACPI claims the I/O ports (default), same as 0 except on IT8696E, 0=never, 1=if enabled by BIOS, has to be supported by the chip)");
+
 module_param(update_vbat, bool, 0);
 MODULE_PARM_DESC(update_vbat, "Update vbat if set else return powerup value");
 
-- 
2.56.1

