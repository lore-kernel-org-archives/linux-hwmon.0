Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651588;
	b=2aCXT9jZY1WFkPmhFqP4LVpdtkUhyOxbA1X5PbE6eNiXodCg0tfvsC6K7W9CwdmBmeKn
	 liuIu+xsbk8STuwr7xXq6L+Jkz79BA/YKi6ez1+O9AS/6cvWDjLZTnHWZ16R9feNwbhXm
	 eK3aUSE3KRr9NI8IU1fKsU2SIKG7bUCA9xTT5CVB4iNvk5rRyHVxalWaw8dIzvi1/M2Qv
	 p75KaV5QDmy1vHd9ny/UQdOXYIqV3P3VpDVtJRnnzlqByxF//2wL/KE5cJQuDLhxFIggM
	 CHMBvEotKusMzxfmKualL+IP8lLbvfc6HN9D5clhC+bWXhEe3OIDnlMNowWyPzAClAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651588;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=8XAzO8CBSBtAkRa+WuK8XYo6ba17oyn8PNx/DcX3jFE=;
	b=44W/LG0Wpxp3Wv/rS2FkGkJCbPDHDPCa6+xFKr84bSZrmjKSBQIJvYFJvQUCi90TBYWn
	 0ZAs8IE25W+V6i+n+QmkfDYNhGacA2elXITqWndk9GNh110ben26z4QCDnq+3zwq7avH6
	 lvb/4HVpgEhuncV+CSVum8Gg6M0ut6qpR+FOf+r9ak4uEXi2l4RFnzcw+2Fqzlijue3vD
	 +HgS3k66U33wRC5J5pI5MSCLDcnnYV9zS1KYaCcoSotIw53515ImLH29a7412/dBkEzEI
	 4CPOknJrmyDKOLAtQTssGpAG/5m8pjy9Hzh85LC3noAFh0cgwl8J4ltTYVdZ7VN7UMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=YcLMfD82;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE89B606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 03:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE89B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=YcLMfD82
Received: from eig-obgw-6005b.ext.cloudfilter.net ([10.0.30.162])
	by cmsmtp with ESMTPS
	id eOCRxfl4LOOJnelIRxfhpl; Sat, 19 Dec 2026 03:39:47 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id elIQxRQ0eI1BWelIQxeS3W; Sat, 19 Dec 2026 03:39:46 +0000
X-Authority-Analysis: v=2.4 cv=a8Yw9VSF c=1 sm=1 tr=0 ts=6b25fc82
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=wHdoTijUt9t7wvcR8TcA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=8XAzO8CBSBtAkRa+WuK8XYo6ba17oyn8PNx/DcX3jFE=; b=YcLMfD82ESrv
	TbPlFtL8I6RfThCIlY1n8JgHzUXJLjZlZl0+wwkEocxF12xrWPJl2DK3eIFpI+pDvY0OSGH9ROF7a
	tkUzGaTsOjj9syRIPGL/I543kpRFcEBWxvhzPJ6kAjaLjz5VrN8H7mewu0Y1vB28b3ZWSwNh3K3NB
	t42i2Wc4CeAKLECcYSZgMhhvEBPjD1zprmVCo7B4/0Z64iGi1T8+DQP4uZjoXHMddFxFJkiacfGXA
	L9QzzuKGU4fY3kGbx0kCS3oVP5pcwqau/rugvwDAwwXNX7lL8CLmUwwqCuvDwasbjG0nuxifalcdu
	7ZdV0nT7V6/PZZ6KNhTI8Q==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:60420 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xelIQ-000000016ol-08GU;
	Sat, 19 Dec 2026 09:09:46 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Nuno Sa <nuno.sa@analog.com>,
	Radu Sabau <radu.sabau@analog.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 3/3] hwmon: (core) Add hwmon_has_chip_config() and decouple HWMON_C_PEC from OF/read
Date: Fri, 18 Dec 2026 19:39:39 -0800
Message-ID: <20261219033939.4045643-4-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261219033939.4045643-1-linux@roeck-us.net>
References: <20261219033939.4045643-1-linux@roeck-us.net>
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xelIQ-000000016ol-08GU
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:60420
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 25
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfPbZ0fAD7QBEj1JmjRdhNle9b4Olv6yo8WDLLEqLlfCzASv/fC1ylzqZ++jqGaiIBakeiPm0AiOSuHPQR/jd/zIb+z7EFS6D8xfwoz+9D/dKbOgUrrY5
 fpVx3rnXa+8sYRL3yk+V3KsvLLNB/WyXI3zY02s5e36PpWREx7dZfD4XrVsoK5hE/HFzsVOy99Sly1L8pvBTirW9G+8JROsK4GW29IiObKlyhBCHqUPXfZV7

Introduce hwmon_has_chip_config() to check for a flag across all
hwmon_chip entries in struct hwmon_chip_info rather than assuming the
flag is always present in chip->info[0]->config[0]. Use it for both
HWMON_C_REGISTER_TZ and HWMON_C_PEC, and start scanning from index 0
in hwmon_thermal_register_sensors() so hwmon_chip need not be first.

Also drop the hdev->of_node and chip->ops->read checks for HWMON_C_PEC,
since SMBus PEC support does not depend on devicetree or on a driver
read callback. Return 0 instead of -EINVAL from the dummy
hwmon_pec_register() when CONFIG_I2C is not reachable (e.g. CONFIG_HWMON=y
and CONFIG_I2C=m), so I2C drivers setting HWMON_C_PEC do not fail
registration when PEC support cannot be registered by built-in hwmon.

Fixes: 4ce6e8a859f0 ("hwmon: Add PEC attribute support to hardware monitoring core")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/hwmon.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 8ada16c61c46..63429db574bc 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -276,7 +276,7 @@ static int hwmon_thermal_register_sensors(struct device *dev)
 	if (!IS_ENABLED(CONFIG_THERMAL_OF))
 		return 0;
 
-	for (i = 1; info[i]; i++) {
+	for (i = 0; info[i]; i++) {
 		int j;
 
 		if (info[i]->type != hwmon_temp)
@@ -315,6 +315,22 @@ static void hwmon_thermal_notify(struct device *dev, int index)
 	}
 }
 
+static bool hwmon_has_chip_config(const struct hwmon_chip_info *chip, u32 flag)
+{
+	int i, j;
+
+	for (i = 0; chip->info[i]; i++) {
+		if (chip->info[i]->type != hwmon_chip)
+			continue;
+		for (j = 0; chip->info[i]->config[j]; j++) {
+			if (chip->info[i]->config[j] & flag)
+				return true;
+		}
+	}
+
+	return false;
+}
+
 static int hwmon_attr_base(enum hwmon_sensor_types type)
 {
 	if (type == hwmon_in || type == hwmon_intrusion)
@@ -426,7 +442,7 @@ static int hwmon_pec_register(struct device *hdev)
 #else /* CONFIG_I2C */
 static int hwmon_pec_register(struct device *hdev)
 {
-	return -EINVAL;
+	return 0;
 }
 #endif /* CONFIG_I2C */
 
@@ -1011,11 +1027,9 @@ __hwmon_device_register(struct device *dev, const char *name, void *drvdata,
 
 	INIT_LIST_HEAD(&hwdev->tzdata);
 
-	if (hdev->of_node && chip && chip->ops->read &&
-	    chip->info[0]->type == hwmon_chip) {
-		u32 config = chip->info[0]->config[0];
-
-		if (config & HWMON_C_REGISTER_TZ) {
+	if (chip) {
+		if (hdev->of_node && chip->ops->read &&
+		    hwmon_has_chip_config(chip, HWMON_C_REGISTER_TZ)) {
 			err = hwmon_thermal_register_sensors(hdev);
 			if (err) {
 				device_unregister(hdev);
@@ -1026,7 +1040,7 @@ __hwmon_device_register(struct device *dev, const char *name, void *drvdata,
 				goto ida_remove;
 			}
 		}
-		if (config & HWMON_C_PEC) {
+		if (hwmon_has_chip_config(chip, HWMON_C_PEC)) {
 			err = hwmon_pec_register(hdev);
 			if (err) {
 				device_unregister(hdev);
-- 
2.45.2

