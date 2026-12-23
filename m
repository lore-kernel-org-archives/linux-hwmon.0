Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034639;
	b=I5a3wOu+YnHgYaCXKAewCU8WyrQH+I8BCIii0veSWqK0aBgHj7X4c/DoEeJGNI5ecVHg
	 vssyI7N2igazsCQpz2ASQejv7fbcndh/uf4nfTgeE/GcAzbTEP8+EgFnyXDV5c1QZ7owU
	 peF0qR517bdaHAnZLmhD61S7LHxoazs7858XDBiGi0tahzOh0Di+LNoLn1uLFgbwbjiVl
	 qsVVdHzcIUXcnzfJQYOQFBkztrmtVN9VQw5g7XzMuvzoQYnprU3NtPkikNt9730jiQwcY
	 a95Mu/U1C5DwxRy5gpwmFHq1nBOWVu3Jxv/P2HghScpUfesQpNG7HdaeI4Kxz6qKQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034639;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLsvW3L9TjnsP3R9R8Kjl9XqXqqnWVhKAnCq2g5uY/c=;
	b=zeE5pk+2u+PJJhW8tHyohI0qw/qLErnBIpJB3bZ4BpEshM5WgPseX3XaYitssPIejcTt
	 Cv7fCv4L6RQbqS3zZluMXxg0JX+2Iv6pHX7atCIzpoW6+sZ/6OuujHhOrnhCba6pQWHh2
	 NWrBATCEP77OthP+qFK1buRfgIhe5rctr45hB6PTghNO/dXFb57XoNPPkQ6hM6zRmpFk+
	 HwDcdRkRtfL3FrEkW+dzlL4yj5/Alb1pDlq0ZMlvqs1bQSyAyavm7aDDeESqv+PQCEMb8
	 RHZuH6N062xD5qy5hKVcXlQzv679riXvRDw8HYXQ4p4OiU0I7ylFz41z/mtjAJyIxmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqH2Yw1T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAA4606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 14:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqH2Yw1T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D99A1F000D9;
	Wed, 23 Dec 2026 14:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798034638;
	bh=GLsvW3L9TjnsP3R9R8Kjl9XqXqqnWVhKAnCq2g5uY/c=;
	h=From:To:Subject:Date;
	b=GqH2Yw1TO/VZyPDLknHF+rL5KFekaSFmD0ofUpNq/ma2Ye7nOOZsFt7pVtAYt20si
	 0QIblc+/EXDNGsp+IJ4MKn9pCgwCckweefAkYkfQ2kKPY5bSmVr3DOP/O65JNCm9FV
	 LjxZVI1AO4m5vG3oEpXwhllxE3cfVJb5QEq2uD47mg/A7fL/Orbrz5TSGLG5Jwfbm/
	 Anoiy3xWF2zec/8CbklYfnZXrwOF6yH7TMYXkS1e3RokzjjcU82CGTJ+h23mU5rIgF
	 fusmnL66fGPXq3sT2uBiYCnGU63MRdYTjcQXu5cVez/sMdRyW5PbTXKVw8a9B7U5xP
	 uq3Y11GsT0z0A==
From: Imre Kaloz <kaloz@kernel.org>
To: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH] hwmon: (core) Demote "not attached to any thermal zone" message to debug
Date: Wed, 23 Dec 2026 15:03:55 +0100
Message-ID: <20261223140355.10304-1-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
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

With CONFIG_THERMAL_OF, a hwmon device that has a DT node and whose
driver sets HWMON_C_REGISTER_TZ logs one "tempN_input not attached to
any thermal zone" line for each temperature channel that no thermal
zone references, up to ten for an adt7470.

The sensor works without a thermal zone, so use dev_dbg().

Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/hwmon/hwmon.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index 6cfcdb9f60b7..1b6642a229ba 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -249,8 +249,8 @@ static int hwmon_thermal_add_sensor(struct device *dev, int index)
 	if (IS_ERR(tzd)) {
 		if (PTR_ERR(tzd) != -ENODEV)
 			return PTR_ERR(tzd);
-		dev_info(dev, "temp%d_input not attached to any thermal zone\n",
-			 index + 1);
+		dev_dbg(dev, "temp%d_input not attached to any thermal zone\n",
+			index + 1);
 		devm_kfree(dev, tdata);
 		return 0;
 	}

base-commit: 5fa67fc46bb2db7e9279449e4b0ca4e375511629
-- 
2.47.3

