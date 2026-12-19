Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.121.94.186
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690363;
	b=LdenTwy67o2vhf2IXMROlfLdK5XG89tQj1X4ZGyMbj6YIbLFMZyvXjFrK7kIfQE4nQIB
	 DEwR6Q0/H6wchyItJPELbTb+TG5dk4ne2OoaWZ/pmgK5syuqUTWtEAoV1JTTqmdGd+PC7
	 fDfyM2F1Nd2T2zflcl395fbUOUIMh3IxD5hv/wRe/oeSCzCA3B7+EvtxHvtZ0oHknaQMX
	 Devqi1C3LWRtmDfmkPKfQc4YsF8KkTVVDYjs8WWA0TKIQ7+GnxGjYn03YLvfD6/nPIikc
	 z30eGMty8R/zJTijr7AdWj4DhJwFbMrqcY4dH8GJDPSV2HTIjxtUUQva5XYnORkVzsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690363;
	h=DMARC-Filter:X-KPN-MessageId:Received:DKIM-Signature:X-KPN-MID:
	 X-KPN-VerifiedSender:X-CMASSUN:X-Originating-IP:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xQQIGkEWGGQ9B7tLPqk0R4r8IpdXJ0ednjew321Z0Uk=;
	b=lIfsDSvo4EjNQNcVQj+Y6zDBeJCTQFHqDl/stIm+BtItznuRT/UAVLQ6ZKIXNwaMiTU+
	 XGx+m3zpULZMxOzTKD4OV1gn4ad9VFMPugVYNTif+ZBnWPj+TaJyHKBF23l5YgPXg8GME
	 CMzr7ssA5iCtEGidQUq2CkS8sIF0FdqP1DOVNi1TfXiVAzcQraOvDI6Q78qRmp4/7Xf3k
	 js69JdaFdeyAKK4qojF4VSYhozAT/hoXjTtYNmDsvnRuiIiOAYylSiUA2rOa+s8RL2V6r
	 jxKg+HdELfsc7xGOY9mMKUM5/cj+ZPRM8wdx4ic0H6gYY1X0fjkTdu+ODk/RE05m8dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=vdwaa.nl;
	spf=fail smtp.mailfrom=vdwaa.nl;
	dkim=pass header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=rxI5xzzl;
	arc=none smtp.remote-ip=195.121.94.186
Received: from ewsoutbound.kpnmail.nl (ewsoutbound.kpnmail.nl [195.121.94.186])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78C43606A32F
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 14:26:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78C43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=vdwaa.nl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kpnmail.nl header.i=@kpnmail.nl header.a=rsa-sha256 header.s=kpnmail01 header.b=rxI5xzzl
X-KPN-MessageId: 17946161-fbb8-11f1-b88d-00505699b430
Received: from smtp.kpnmail.nl (unknown [10.31.155.5])
	by ewsoutbound.so.kpn.org (Halon) with ESMTPS
	id 17946161-fbb8-11f1-b88d-00505699b430;
	Sat, 19 Dec 2026 15:25:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=kpnmail.nl; s=kpnmail01;
	h=mime-version:message-id:date:subject:to:from;
	bh=xQQIGkEWGGQ9B7tLPqk0R4r8IpdXJ0ednjew321Z0Uk=;
	b=rxI5xzzlMCWOpmm9siuS0XLZNpgsE/rw/m7fIHUBLHR+LDJ2uqjXnHt+mhveDRZ5hR2v3gs13PzYn
	 mAYQ8R41a2xJjJ4Hw5NIp/wfExXUxeZRQa/pWl5ID74Hhu8LTlXMv1+EVS63AJDifWcbpxcI0ZBfQH
	 bc9JdykxkCvsengU=
X-KPN-MID: 33|cuTgTcTNGN19l/jg/t1au9n6L4QopngwxSX98SmTpRb0thDHOBE240qs5LgPKr9
 5I7rxjnjL1DVKZIpp5zefnQ==
X-KPN-VerifiedSender: No
X-CMASSUN: 33|JwYhIYtPj0/UgmrRFW8Iy2poADHAT6VWZa+LXKu14BDiTypwcVb+v85Q/RKAF0r
 oY8fRjYldiZ3g80/03AeFYg==
Received: from natrium (77-171-66-179.fixed.kpn.net [77.171.66.179])
	by smtp.kpnmail.nl (Halon) with ESMTPSA
	id 177a2fd3-fbb8-11f1-a96b-00505699b758;
	Sat, 19 Dec 2026 15:25:51 +0100 (CET)
From: Jelle van der Waa <jelle@vdwaa.nl>
To: Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	Jelle van der Waa <jelle@vdwaa.nl>
Subject: [PATCH] hwmon: (nct6775) Add ASUS ProArt B850-CREATOR WIFI NEO
Date: Sat, 19 Dec 2026 15:25:49 +0100
Message-ID: <20261219142549.13871-1-jelle@vdwaa.nl>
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

The ASUS ProArt B850-CREATOR WIFI NEO has a NCT6799D compatible chip,
which is also accessed via ACPI.

Signed-off-by: Jelle van der Waa <jelle@vdwaa.nl>
---
 drivers/hwmon/nct6775-platform.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hwmon/nct6775-platform.c b/drivers/hwmon/nct6775-platform.c
index 7e09fd387d96..9d52909c3669 100644
--- a/drivers/hwmon/nct6775-platform.c
+++ b/drivers/hwmon/nct6775-platform.c
@@ -1397,6 +1397,7 @@ static const char * const asus_msi_boards[] = {
 	"ProArt B650-CREATOR",
 	"ProArt B660-CREATOR D4",
 	"ProArt B760-CREATOR D4",
+	"ProArt B850-CREATOR WIFI NEO",
 	"ProArt X670E-CREATOR WIFI",
 	"ProArt X870E-CREATOR WIFI",
 	"ProArt Z690-CREATOR WIFI",
-- 
2.56.1

