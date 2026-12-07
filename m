Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624573;
	b=CI+DgUZmldqFFPhAKZkadlFAR0h8NFtIYwfe2171+4JbLCd+QVslI9WWtx/5m8CZ2xPJ
	 z6/ztzWURut/KPetTbcyIJQg03R1AQBUbfRaWPKhv6/eR2zYaggz5/htMaxInT3wrldU/
	 7CuTa2/lWpyZe2C5IKZZbIT+U90F9vnrHXZ8RXN9ic2tQeAczI7xdVcTs37OL5gzVPI2E
	 O7hgtAbBz8neWWrNpb12Bmtw2DHfa59X+d1rdJnDc2Fd82UAZ/qFyctYDohTdCwNHrO0k
	 0a2BfE/m4JLBl+JL1JnyQGhhlp3AWkxV1Iu+18WpWjw4sRG+4k9Vc3C0vy4YqdFA+aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=mVN0et/evfP2ToqRLJ9exfW02F52BFxbhFvI39KxTDA=;
	b=MgF5yJht6nhiRwrxi0b/yQw3Rv/7Z1EIe3Q8UmRwDySG8KJl0PfpCBJSjaJRYRSgsY9u
	 2xGr7t52obAqppbjogoLn6VSOqFM2TBanznSZhihddoEM1LedJb/gE8+Llw1EFue2JcaK
	 kuAsAFgamACEER2jfZjLZsOMx35DlOzYLi2tOVL5ti/JfJcL3NXffrZ9ERVGKVyf/wkWJ
	 lwb6L9hzHbpti7/Iz6r4i57TzwOyM0tFNsTNFooB40zYkZ1+ejQqNriZmhoY1wNGaOb9q
	 O4k5Y7PD2LDh7spZWWTEbBklanvKBqKt0k/IDpkZPuIp9tBT8YgiSaBA+u+Gkatyrow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C49OFkcM;
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EAC606A31F
	for <linux-hwmon@vger.kernel.org>; Mon,  7 Dec 2026 06:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C49OFkcM
Received: by mail-pj2-f11.google.com with SMTP id d9443c01a7336-2f19728fa01so17737025ad.0
        for <linux-hwmon@vger.kernel.org>; Sun, 06 Dec 2026 22:22:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796624572; x=1797229372; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mVN0et/evfP2ToqRLJ9exfW02F52BFxbhFvI39KxTDA=;
        b=C49OFkcMRh4HI46Kll0RfgklUTh0CTTluW4Kw1aKF97Fg1nqqh7C1qkSTliHNRW6Gb
         1mOUWj0cBMoL2Ok6fPkY9pgDD1xUs2PrdkuYz/K+XWxGxAKeMjXbqEOINV8SFsIgK1CD
         NL3PQ9V6rJQ4o2L8xh54Wbp9aTE87CWmMyYo/XVR/S6J/vBtRfKntvPuoeMXiMx8YV3Q
         qBhNuQlhO5tRucE7sv15nkSpOZzk3vfeRFFVxPzzg0D68HpGQDy+Ujw4SHWhQv4yjk+Z
         aXUzUg8jfvu9Xi3GYIyJvUZCgfUTDE+YK+VHRTHq81UkKK6ucyjGSx8cCDH68riQkRoE
         mxRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796624572; x=1797229372;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mVN0et/evfP2ToqRLJ9exfW02F52BFxbhFvI39KxTDA=;
        b=WlpY3WpeCGgR+Q3D+85eBxsehtM2UC16tdhR4FmKT9LIiTq/UbJR41cmEUmyDLZnRH
         OXihH5cyGFDhF4G7+jn5QNmLezY4w2vMZI7QEgtw+FZbm32FFokV2IhfpDMtIMwKHrhM
         79kkpFvPbLw16TyMQ1Qsfe6F3AFeolWmPXAjOepcE33Pe/TM51EzBJ+DsKtVARgrbyw+
         eVkXVGS9F/IC82+zQfc+S+Kl3EtR4gagWvo206QgtilVXy9E1JzCTyrOAvEN86O8IvFp
         0F440L3pF6bpZKv0IhnGmioJceq1Jnt2ucM3lQ9HLaNNB9/p1eHeMooUgTX2wkn/tncl
         AGAg==
X-Forwarded-Encrypted: i=1; AL+hErHwNjqh0sNaNfcnmEzswlY4OQK6IRMg5TYDt6j4+vrjvMMaHiCKthRpq9Sf6KFk2Bb2/8NpdCIDt4nf4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBdM1vVVw9I0ijssbidgsbkT+J8Npn7cbaEYCR9Sh4W1CXkpJp
	VTiUBtSnA+Cu3phfgeu0H6mp62neSue6VjtpDdHgNQuSu3YpaYc1AgM1
X-Gm-Gg: AZFdTZcGlAdlv0ZnIHzxNW3cYtKpZ41bmF0KJjm7jWTGiSJqCYPIcATwl2zYnoOxaNT
	/XJIxlalV0oaTgErQmYt1/YKelKVj0ly51YjKY+vZnN3peuc0Z3CkBBZeIreLvLqCCysR+NW7To
	roUIHrcGoyd+xugF8kAdG9IoEhGWWEJqsdyq4NZk15ii+F119zEzwejd980MQkGYUS1tYq6PWux
	6L3+76A1kUDCI7tzT8T8JxWteU0qIBjyce2stpgLTys0RkcvmEtscAma4+gMdL9QT9wwvstoZ+4
	eS9cN3pLlvTPx3Ehr+iXySY/i8R+XR7b83/7GtZnuMwGcbZQDcealNr+pEc+LcUJ0sQQZNRur1K
	hPOOJ99a/HBa4GTMpgu++TNQ6D3GF2hUZ0LIUOtm8bWl+eiJ/+I13kv3CuSO1d8SnQFhbACa2qM
	y6bKvtpqIxxlZi3Ab+5ZFfx55agnPjZVEdlXBmgU2StyJEP37nmJygtlaeyd3TAqWZQ0oQLR/7I
	pIw+1PWoDXemsr66pgUphDkUMYQR0uHOQ7WNcJyxuU4V5FLP0NCN0iF7kxo7u9KKdEaExytwCh7
	u6dPuSreTRy/kYBby6FWYsOkNMd97BT8oZzpwWK41oQ4zxJnbQZgFTOD0UUicTlj2VHPhdB+Iv/
	58epw/To7dfb96sX4I13UrvCr64weqsd41TrvoVuDSMLYoCL9uAtyJldyQUW/nw==
X-Received: by 2002:a17:903:240c:b0:2f0:3d60:9165 with SMTP id d9443c01a7336-2f1ba13a40dmr98496385ad.11.1796624571781;
        Sun, 06 Dec 2026 22:22:51 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791d62bsm43285425ad.39.2026.12.06.22.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 22:22:51 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Mon, 07 Dec 2026 17:10:48 +1100
Subject: [PATCH] hwmon: (coretemp) Keep core temp_data on a list
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261207-coretemp-core-list-v1-1-f8a8a5cf1dea@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2Oy27DIBBFf8ViXSTA5jH+lSoLHuOaqsYu4DRSl
 H8vdqLs5o7unDl3UjBHLGTs7iTjNZa4phb4R0f8bNMX0hhaJoIJxQXT1K8ZKy7bOdCfWCrt+x4
 gBImAQNrhlnGKtxP6eXnmsrtv9PUgHQ1nC1KXbfLzsZr/ljXRhLdK94RXTCe8vFgZf/fmVZ9As
 tnq52Y1dgrDhFxMA3AutAmuOTIFjhmlgU/gJZ+84fb90a/LEuvYGZRiAAkuGGusdoNWQgTBlQ9
 gmDJeaoZhAHJ5PP4BFFgynSIBAAA=
X-Change-ID: 20261207-coretemp-core-list-33399dd5e9e9
To: linux@roeck-us.net
Cc: asafbertizlioglu@gmail.com, sashiko-reviews@lists.linux.dev, 
 bakshansky.lists@gmail.com, sashiko-bot@kernel.org, 
 linux-hwmon@vger.kernel.org
X-Mailer: b4 0.16.0

Core temp_data pointers are kept in pdata->core_data[], and each core
takes a slot from an IDA bounded by the array size. The number of cores
isn't known when the array is allocated, so its size has to be a safe
upper bound.

The array is only used to find a core's temp_data when a CPU goes
offline. Put core temp_data on a list in platform_data instead, and
drop the array, the IDA and nr_cores. With index gone, add is_pkg_data
to mark the package temp_data.

No functional change intended.

Suggested-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
This applies to hwmon-next on top of commit 19ed1ea2376a
("hwmon: (coretemp) Fix missing sensors with uneven core counts").

Only tested in QEMU, with 2+4 cores, with and without SMT.
---
 drivers/hwmon/coretemp.c | 56 +++++++++++++++---------------------------------
 1 file changed, 17 insertions(+), 39 deletions(-)

diff --git a/drivers/hwmon/coretemp.c b/drivers/hwmon/coretemp.c
index d31a05c537ad..8bff363507c6 100644
--- a/drivers/hwmon/coretemp.c
+++ b/drivers/hwmon/coretemp.c
@@ -59,6 +59,9 @@ enum coretemp_attr_index {
  *		IA32_TEMPERATURE_TARGET MSR.
  * @last_updated: The time when the current temperature value was updated
  *		earlier (in jiffies).
+ * @is_pkg_data: If this is true, the temp_data holds pkgtemp data.
+ *		Otherwise, temp_data holds coretemp data.
+ * @node: Entry in platform_data->core_list, for coretemp data only.
  * @cpu_core_id: The CPU Core from which temperature values should be read
  *		This value is passed as "id" field to rdmsr/wrmsr functions.
  * @status_reg: One of IA32_THERM_STATUS or IA32_PACKAGE_THERM_STATUS,
@@ -71,7 +74,8 @@ struct temp_data {
 	int tjmax;
 	u64 last_updated;
 	unsigned int cpu;
-	int index;
+	bool is_pkg_data;
+	struct list_head node;
 	u32 cpu_core_id;
 	u32 status_reg;
 	int attr_size;
@@ -86,11 +90,9 @@ struct temp_data {
 struct platform_data {
 	struct device		*hwmon_dev;
 	u16			pkg_id;
-	int			nr_cores;
-	struct ida		ida;
 	struct cpumask		cpumask;
 	struct temp_data	*pkg_data;
-	struct temp_data	**core_data;
+	struct list_head	core_list;
 };
 
 struct tjmax_pci {
@@ -152,7 +154,7 @@ static const struct tjmax_model tjmax_model_table[] = {
 
 static bool is_pkg_temp_data(struct temp_data *tdata)
 {
-	return tdata->index < 0;
+	return tdata->is_pkg_data;
 }
 
 static int adjust_tjmax(struct cpuinfo_x86 *c, u32 id, struct device *dev)
@@ -482,31 +484,15 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 {
 	struct temp_data *tdata;
 
-	if (!pdata->core_data) {
-		/* Packages can have different numbers of cores */
-		int nr_cores = num_possible_cpus();
-
-		pdata->core_data = kvzalloc_objs(struct temp_data *, nr_cores);
-		if (!pdata->core_data)
-			return NULL;
-		pdata->nr_cores = nr_cores;
-	}
-
 	tdata = kzalloc_obj(struct temp_data);
 	if (!tdata)
 		return NULL;
 
 	if (pkg_flag) {
 		pdata->pkg_data = tdata;
-		/* Use tdata->index as indicator of package temp data */
-		tdata->index = -1;
+		tdata->is_pkg_data = true;
 	} else {
-		tdata->index = ida_alloc_max(&pdata->ida, pdata->nr_cores - 1, GFP_KERNEL);
-		if (tdata->index < 0) {
-			kfree(tdata);
-			return NULL;
-		}
-		pdata->core_data[tdata->index] = tdata;
+		list_add_tail(&tdata->node, &pdata->core_list);
 	}
 
 	tdata->status_reg = pkg_flag ? MSR_IA32_PACKAGE_THERM_STATUS :
@@ -522,30 +508,24 @@ init_temp_data(struct platform_data *pdata, unsigned int cpu, int pkg_flag)
 
 static void destroy_temp_data(struct platform_data *pdata, struct temp_data *tdata)
 {
-	if (is_pkg_temp_data(tdata)) {
+	if (is_pkg_temp_data(tdata))
 		pdata->pkg_data = NULL;
-		kvfree(pdata->core_data);
-		pdata->core_data = NULL;
-		pdata->nr_cores = 0;
-	} else {
-		pdata->core_data[tdata->index] = NULL;
-		ida_free(&pdata->ida, tdata->index);
-	}
+	else
+		list_del(&tdata->node);
 	kfree(tdata);
 }
 
 static struct temp_data *get_temp_data(struct platform_data *pdata, int cpu)
 {
-	int i;
+	struct temp_data *tdata;
 
 	/* cpu < 0 means get pkg temp_data */
 	if (cpu < 0)
 		return pdata->pkg_data;
 
-	for (i = 0; i < pdata->nr_cores; i++) {
-		if (pdata->core_data[i] &&
-		    pdata->core_data[i]->cpu_core_id == topology_core_id(cpu))
-			return pdata->core_data[i];
+	list_for_each_entry(tdata, &pdata->core_list, node) {
+		if (tdata->cpu_core_id == topology_core_id(cpu))
+			return tdata;
 	}
 	return NULL;
 }
@@ -623,7 +603,7 @@ static int coretemp_device_add(int zoneid)
 		return -ENOMEM;
 
 	pdata->pkg_id = zoneid;
-	ida_init(&pdata->ida);
+	INIT_LIST_HEAD(&pdata->core_list);
 
 	pdev = platform_device_alloc(DRVNAME, zoneid);
 	if (!pdev) {
@@ -651,8 +631,6 @@ static void coretemp_device_remove(int zoneid)
 	struct platform_device *pdev = zone_devices[zoneid];
 	struct platform_data *pdata = platform_get_drvdata(pdev);
 
-	ida_destroy(&pdata->ida);
-	kvfree(pdata->core_data);
 	kfree(pdata);
 	platform_device_unregister(pdev);
 }

---
base-commit: 8e524959bd8a8a7b47622d216cd98068c570ed49
change-id: 20261207-coretemp-core-list-33399dd5e9e9
prerequisite-patch-id: 6edfe12f4911278db026069b086791f9c51fc81a

