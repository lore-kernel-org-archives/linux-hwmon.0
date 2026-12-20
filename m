Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.18.0.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795341;
	b=KEyhUuGUPSSb4uLD0mLprDTD0Fk+HGgxcMjXx4EY9wS5fcrTVnfPyh2bgb89fKHbmXxU
	 6OHMia1JFTZIaP6BeRQjdwx5V2y71+nQ1D0JAiCyWO/o+/9EeRF8SpLGQ3et0xHUlvsSO
	 PWvsSI+8tDcMZ7EQI22v10H29uyudIAGzDrOW9BAxevy5VmyicMxWEGyhQ1qJj6+ihwBr
	 nluPCBNgVYJFeT2AKT5YhfeJqerFMFIf8R0Ao4ns45cXj1SCcXlZ4Al7tFbAM2aNA6jyX
	 m60/n51pH9NMf0Y7SjE0FiFUY4e8/CL4Tl+HSfclPfsaGWVHMwhzxbLROhZp5Q69q5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Auth-Info:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3IUjR/N0LAGjyhT2N/jcbPxQEhNrJaPNedPFDyj0iRw=;
	b=uCaG16M5OrWtHrNz52FOZFjUsmDIMxT+ci+RNDw9pJGyp4hH3Vc4pbKUK/TgJHzf+PjA
	 IJHCPip4MUVDmxHnISf5NwFvX5e/fQCNjy0gtXE40x19TtylvfxhJyI+/vO/1Pd0TiMPL
	 1p1o1NqLkUio75nPAUvQdgAN+JK5jfywWOsFPqZggYhtxG4gwxghAGyHVo2VnbziPEdxu
	 ZAjJGkop59ZUIvXq+EfB58Q77RPjZY3pHq3YjsWhTbGndg5ffK2vjtp2d+ZEvaqOe53av
	 UK4/S8Gqk1Es2hR641KzukRA6VCnHZspgE9I7Z4+4zLGnBB5u2qe5cLt1EU2JFcViZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mnet-mail.de;
	spf=pass smtp.mailfrom=mnet-mail.de;
	dkim=pass header.d=mnet-mail.de header.i=@mnet-mail.de header.a=rsa-sha256 header.s=r1 header.b="iC/XffJU";
	arc=none smtp.remote-ip=212.18.0.9
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF33A606A32F
	for <linux-hwmon@vger.kernel.org>; Sun, 20 Dec 2026 19:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF33A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mnet-mail.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mnet-mail.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mnet-mail.de header.i=@mnet-mail.de header.a=rsa-sha256 header.s=r1 header.b=iC/XffJU
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jss764THYz1r6nJ;
	Sun, 20 Dec 2026 20:35:30 +0100 (CET)
DKIM-Signature: a=rsa-sha256; bh=3IUjR/N0LAGjyhT2N/jcbPxQEhNrJaPNedPFDyj0iRw=;
        c=relaxed/relaxed; d=mnet-mail.de;
        h=Date:From:To:Message-ID:Subject;
        s=r1; t=1797795330; v=1;
        b=iC/XffJU7Wq3AxDb1KvYMjxD1UubpOwqTY5VX7SiL/9FV1vJcInsKf7jv5aWGl0I
         tOFXQt061//zFfljoyhBtvDJi/SGiFlpTKoVT1OjJSBvrEReRo5BlJEJgjGL7EU7
         jtqaHv4YsPN46sPZ8VdhEhxHuz9gNfszV8VVl/jSpuM9xyErDyN4wC61z0nQ25fR
         gXl5lvFD+2iEtPFKwNJa3AmMsirR1lscheX8Oet/0tXhFqjTeSPF7gk5ZxnCROHm
         xWdyuooyhzHWVDM0+8dEzQJPmhNjeilJAJ4gj14fkD05Jtb2nhlC1pOiZdNIZZXd
         M+kb1s9MAb/978LnlAGFtw==
Received: from frontend03.mail.m-online.net (unknown [192.168.6.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jss7649d2z1r6nC;
	Sun, 20 Dec 2026 20:35:30 +0100 (CET)
X-Auth-Info: BLLhIYz6tvJ4e/MMVN2p2jk66AeixctvWbk47i3CQL5+luJ1LkCctg3KbpqkFsjT
Received: from HeavyHitter.fritz.box (ppp-88-217-66-125.dynamic.mnet-online.de [88.217.66.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.mnet-online.de (Postfix) with ESMTPSA id 4jss762HXFz1qqlS;
	Sun, 20 Dec 2026 20:35:30 +0100 (CET)
From: Tobias Weber <webertob@mnet-mail.de>
To: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Cc: Tobias Weber <webertob@mnet-mail.de>
Subject: [PATCH 1/2] hwmon: (nct6683) Add customer ID for ASRock X870 Taichi Creator
Date: Sun, 20 Dec 2026 20:33:56 +0100
Message-ID: <20261220193427.1011696-2-webertob@mnet-mail.de>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220193427.1011696-1-webertob@mnet-mail.de>
References: <20261220193427.1011696-1-webertob@mnet-mail.de>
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

The ASRock X870 Taichi Creator has an NCT6686D with customer ID 0x1655,
so the driver only probes on it with the force module parameter.

Add the customer ID so the driver probes on this board by default.

Signed-off-by: Tobias Weber <webertob@mnet-mail.de>
---
 Documentation/hwmon/nct6683.rst | 1 +
 drivers/hwmon/nct6683.c         | 2 ++
 2 files changed, 3 insertions(+)

diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
index 8cef7fa..92df221 100644
--- a/Documentation/hwmon/nct6683.rst
+++ b/Documentation/hwmon/nct6683.rst
@@ -140,6 +140,7 @@ ASRock B650 Steel Legend WiFi	NCT6686D EC firmware version 1.0 build 11/09/23
 ASRock Z590 Taichi		NCT6686D EC firmware version 1.0 build 01/25/21
 ASRock Z790 PG-ITX/TB4		NCT6686D EC firmware version 1.0 build 01/22/21
 ASRock B850 Steel Legend WiFi	NCT6686D EC firmware version 1.0 build 10/29/24
+ASRock X870 Taichi Creator	NCT6686D EC firmware version 1.0 build 06/04/25
 ASRock X600DC-ITX		NCT6686D EC firmware version 1.0 build 12/23/25
 MSI B550			NCT6687D EC firmware version 1.0 build 05/07/20
 MSI B550M			NCT6687D EC firmware version 1.0 build 05/07/20
diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 13f4de3..f7586bf 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -224,6 +224,7 @@ superio_exit(int ioreg)
 #define NCT6683_CUSTOMER_ID_ASROCK8	0x164a
 #define NCT6683_CUSTOMER_ID_ASROCK9	0x165f
 #define NCT6683_CUSTOMER_ID_ASROCK10	0x161f
+#define NCT6683_CUSTOMER_ID_ASROCK11	0x1655
 
 #define NCT6683_REG_BUILD_YEAR		0x604
 #define NCT6683_REG_BUILD_MONTH		0x605
@@ -2074,6 +2075,7 @@ static int nct6683_probe(struct platform_device *pdev)
 	case NCT6683_CUSTOMER_ID_ASROCK8:
 	case NCT6683_CUSTOMER_ID_ASROCK9:
 	case NCT6683_CUSTOMER_ID_ASROCK10:
+	case NCT6683_CUSTOMER_ID_ASROCK11:
 		break;
 	default:
 		if (!force)
-- 
2.56.1

