Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619597;
	b=HFo8bDj+X3FhoN5I8+nXPPTEwBCDTmCi0NasLVK787+ST887a/npRgOYB1o/MnmZZKKM
	 UAY0KOrYQT7nU0qb55KUnZxoKsk21tKKpHTTBT0P4xCHKz90a7eiKXeSybPYwKdvAn4Hn
	 98XkAOJn876X2etoqLX800+iKhdM/a5E/zX8sPQK5kzOArkJdq55pc/cCplvOnviNMO+g
	 aOobZO3p++0HiQys9RywXD09Kkc+vTW6y8LS5BTOTzmnZyHCTzjJzcb+NeZPzXmO0S9TX
	 TMR9o+cLoRF0VtCQSdjxZC8ILiK7AyfzwtC0ZArs9WhWIn4XIS27n2KevGn9eGTlAbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619597;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:
	 X-Source-IP:X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=way5kKqL7mnvhEDYeVC0bR0V9GpGtqDFASj/P3xkAAY=;
	b=dXG5oDK7XFmpltUQ2hHUL/ZpNufemkCD5R8QLHEZxy396iwYhXd5s8qGxG2tzYnKfZNQ
	 PDEtOjzDF2RnQC5paMGHNmLTLQWBA4KwB8WKkNOQNlQ503K/GuBLAfp2mmw6yBlLXpeWS
	 2iB3Pjb6eK4rCsVXasT346nq6ny4/8QY5R8VH7zpXiaVWfrieg3b9YuskFBKAYuRsYhlm
	 cqtGUsFNUO9YmA5KGXkiYnZTlpYd5IkcWL+EASDfEwiaUbW7aVuLCs8iZO42Mt36s+m49
	 imNG1lEeWVoyBeP5M9TF3h/agUCCRUyDACA2uQ+XPkdaUCaiPfyythy1mFHe74chNcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Acbo5hw+;
	arc=none smtp.remote-ip=44.202.169.37
Received: from omta038.useast.a.cloudfilter.net (omta038.useast.a.cloudfilter.net [44.202.169.37])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58BCA606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 18:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58BCA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=Acbo5hw+
Received: from eig-obgw-5001b.ext.cloudfilter.net ([10.0.29.181])
	by cmsmtp with ESMTPS
	id ecHNxB6MlV16IecySxMsdN; Fri, 18 Dec 2026 18:46:36 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id ecySxLC8Ukya2ecySxSgHk; Fri, 18 Dec 2026 18:46:36 +0000
X-Authority-Analysis: v=2.4 cv=IqQecK/g c=1 sm=1 tr=0 ts=6b257f8c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=_jlGtV7tAAAA:8 a=wHdoTijUt9t7wvcR8TcA:9
 a=nlm17XC03S6CtCLSeiRr:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:
	List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:
	List-Archive; bh=way5kKqL7mnvhEDYeVC0bR0V9GpGtqDFASj/P3xkAAY=; b=Acbo5hw+FA42
	w1yLHtGkaozxbrzW+jISZAYeitQ6ece1ou1+4i2pzokpHAkvieSJjUNO0EfAHMoz4XUippnyTTJug
	wj+YgzW9sq8LcZtkCQx18+H+m3AX8Lqy7yBbHsBOz62GA58D9lhnJUhDhhzF254pekW3IL8hK6HOR
	kP2QPE38j0qo2QVpBTaBouLB0xAVjVM7ykasafTSY+i6K1Zq26jSf+XPp7r6UjoJbQi7JSY6DPAJ3
	i4Gp1In66HkZm//THRZpXHpVP1EYwevdBZbcJrMleLxgLw6HoQiAHqpqDqw2RZ4ODuyCwtFdvmoV/
	CMmcX7HJySLFC89X2Q3CpQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56546 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xecyR-00000001aI6-2xwB;
	Sat, 19 Dec 2026 00:16:35 +0530
From: Guenter Roeck <linux@roeck-us.net>
To: linux-hwmon@vger.kernel.org
Cc: Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guenter Roeck <linux@roeck-us.net>
Subject: [RFC/RFT PATCH 1/3] hwmon: (core) Add hwmon_has_chip_config() and decouple HWMON_C_PEC from OF/read
Date: Fri, 18 Dec 2026 10:46:28 -0800
Message-ID: <20261218184630.3957362-2-linux@roeck-us.net>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261218184630.3957362-1-linux@roeck-us.net>
References: <20261218184630.3957362-1-linux@roeck-us.net>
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
X-Exim-ID: 1xecyR-00000001aI6-2xwB
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56546
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 34
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfF9Xy1LoTnorzT6dnR+q62ZH6DtEYjVzarlxW1GiOywamrpT1NXyy01plUXJk3vKEiIx203Gv1mx2Prkew1Al5QDAlXfDhUyisAWTL1CF0xdC17CP8pW
 GOdrjY+d8ZnC6KSoABL+aQirS0ZPxnbItlPEPEPMvq/EJuEIuUI49f3F5XROcc9d258VlPDcInr1YvQGc93kso25gpQxfLZ3D0dxoErrRxyeaLzMC0nisXij

Introduce hwmon_has_chip_config() to check for a flag across all
hwmon_chip entries in struct hwmon_chip_info rather than assuming the
flag is always present in chip->info[0]->config[0]. Use it for both
HWMON_C_REGISTER_TZ and HWMON_C_PEC, and start scanning from index 0
in hwmon_thermal_register_sensors() so hwmon_chip need not be first.

Also drop the hdev->of_node and chip->ops->read checks for HWMON_C_PEC,
since SMBus PEC support does not depend on devicetree or on a driver
read callback.

Fixes: 4ce6e8a859f0 ("hwmon: Add PEC attribute support to hardware monitoring core")
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
---
 drivers/hwmon/hwmon.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 8ada16c61c46..7131b96b4b7c 100644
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

