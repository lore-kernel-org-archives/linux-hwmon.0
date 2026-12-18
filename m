Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607764;
	b=Thf34qakO8VhP2WXR9x9Q6+XpU4kh0glR9OD1emv1POw1PeS6Tyo3BOXx98OroylDLV6
	 8k2cMWdgQXWq6LcjfiQoYrxNk11L9zZDFxWnpFTPpmXWfFbVBszU/OWGoyE46111+/GMJ
	 p6NIAplPEdU+FBr1ayaA52VhXEzy4x3Crxf7SU1cOD36Cd/dJOguO3DjHsCaQS/UbD1Tn
	 Qj7B7HHoFA+qBBgVDcSPGwxBHoJDwo2+OdLt6XlLUrdQM9HEhah/5pxIlA8S1ZtOAqviP
	 YU1t0leAR32iknzhY5J1Y0UCtpFfCgXxemaq5S1PZeTUh+vyIxBwhWONlFPmqXd13jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=kTX4RdpiwvnWxk46lSEfdEw8/Ma7fzEX+kVa3w4DUao=;
	b=UtAzuQCcpnNbOH/wl+rK7pU5PF9gonM7zd2C80a7F5SDPXRaBqn/EBQrsPxrYnGx44xl
	 M9PS2hvFptj/sBrEYUu2Kcjj3wT3T04YwAj9XONIRPlz7ZbYRFFPK+AhJ5Q4V8v52fRHW
	 AgCVq9PO4rxG5U5tH2hy/GNFYkO6W5BHvVkuO9xHhMpAUGEGtQSPsZRwJKqbXNJGbxtsg
	 DF6MAoAh1ZZyQB/EfJX6ZwtgZUqwjsr49z+Lz8oEnyEG0CurTj3JsFH6l0OJwWsGcvdtI
	 8P1P0kvIUZZhrAq+pNchMFk2r4qbJ1lqxQjrSas0v0EnQcsqi6zUpgozCTndLmTAYwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="j/4jua1A";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DD6606A680
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 15:29:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98DD6606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j/4jua1A
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso17883875e9.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797607762; x=1798212562; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kTX4RdpiwvnWxk46lSEfdEw8/Ma7fzEX+kVa3w4DUao=;
        b=j/4jua1AAF3zseZdvv6KwiehTrwwr+zNy7m81Ll7Cae1fksjNltlZFGj7rqNAiCJaN
         QPvz0/EKVoegp6HTt6MzhnPszrZhfrQtvSoGi6pHcSDkI/utEjagKKFKMYavIuJg+inv
         cUrGFqwXqS1tjtRr0OCEtZbhsjIHa06DDFxAfhdk01hZwJe6ogRKo9P1fYGnXWD9j+u/
         d+lLP4j6NBuevbfjuJa7pglXbAPMPUHoMd1Y7BVEfCiG+sT0CPneUrD8NH9xIGKRuj+1
         c7A5/hduyVRFuIWZcOyq2c+2OZmKy/5K4Q2nEzjh0VMvHdQsgF3jVkaLVBLC0zt6hOvU
         vi6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607762; x=1798212562;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kTX4RdpiwvnWxk46lSEfdEw8/Ma7fzEX+kVa3w4DUao=;
        b=o3T9EQ4gj5w0exXexrinIPEP+zVur+IFDBblr+fb5uoh6OxIUwXnP15chMVF4idYDf
         3Li3oenWXL6g0xjFcC3TMut8NFmNQstbxQFhlyGDjj4mbLmMG4n0G120n3i/Dpl5drLC
         7VHGtLMRezU4zpp9ZFiboO8wCINEKin12NUCbIKkFsZeLeWu+KPJiuAIExsu3XCETs5o
         SJgJuDT2LjTrjHseJ7NyewsSUtK/f6QHVLUwhl+jJlJEI2yLd4LaiVWHLkcrTFc7nqSm
         8e14mo3CyUi4BDIkYbTDLFmjjp2G3nfTWOGDdIwD0rmRL+V7iMlTc/MMJnP3Edl3G5wY
         ZCJA==
X-Forwarded-Encrypted: i=1; AL+hErGaOp3azzq95zubt7Jv4YsBrvnctoA1jHSWZvHi7wSgvS4qCg1/exs+ar0GnAEUkPO5eYruUPT5xzieqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEHdVA1bUP7UtT+8ipf/K0PC7OoSws9xMbN4Tzzo9cB+/hJktb7
	BXH0rdkOAddzBOH8TsQsHIgzJ4i0q/B+P5/as8V+uF+TwgKm12cS+xV5xN6kVB+4/I8=
X-Gm-Gg: AZFdTZdVFJYIWjcE7+ZUiOlT3I8jAWCOciGWX/nRfiJiMWqPTsklReNgzvFTf/rHdEq
	qIuc/N22qEgO7OghVVZLS/PD+K6RE3uBGkqRvBkJPVmmLR8jRCxkqbiJe01ZIqi8VWnYjD1aJc/
	oAQ7DNC4Lh8HmzpBJnkz+8UPhIn+UtP9G8MWOGfQSxeUPibvaihXz3eheD7Wu5CKfuS3GBfJ1hu
	RLH6SkASSXFFd/6eOebHun3d8rD4fZ1BzruqR+871G6otoy0bg5iJiwsSbJQQWm3Ciyfljt/gRl
	C6c701LOKWEeZ0wX3z/MumuomVF7mQkHO8VTnzQE4ysSNgbR2Vk3agHzfkm8CCkjoxlrd46lDgj
	w+OfLyTmGj9l/vOzUbT1NBaYYVpb6hi137mef4UkZd1BbFq/SOQWZM0yq6HOBy9+OFhB5wevL9F
	dV2uMjjg8id2Kt27gpwrw/Z48RRz7Il/8Ix3vDW7zOg55Q5EMf1yHX64FokoVBbaOuERK+6qWHQ
	am26daIi4wOO7CuGcRavUcXnNukpOeF9oEnwlJULyGbJp83As70/ukxX0KH0tpXFYylb2Mj/0h3
	AmciEsbM6Z/Q7GwCgrorIrYrTcyD2oXlnfYj85XAeZ8telJQB4rerqLFYv3Ow9UIAuWCT0W8acX
	oY09QrQHX+K+XiAPuLQLOnpSFeYuSfEfUCrb29l0=
X-Received: by 2002:a05:600c:8b32:b0:4bd:8f32:ac1a with SMTP id 5b1f17b1804b1-4bda5f4d040mr45096815e9.13.1797607762002;
        Fri, 18 Dec 2026 07:29:22 -0800 (PST)
Received: from localhost (p200300f65f125a0810b4c1c0c6828348.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:10b4:c1c0:c682:8348])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm1902725e9.14.2026.12.18.07.29.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:29:21 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	linux-hwmon@vger.kernel.org
Subject: [PATCH 05/20] hwmon: (axi-fan-control) Simplify device matching
Date: Fri, 18 Dec 2026 16:28:01 +0100
Message-ID:  <e19d40117176868613dc3689a018286cbf8904da.1797606280.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
References: <cover.1797606280.git.u.kleine-koenig@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2782; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=vjTnOi3cJAdoNI2efDJQ4ehpnUk/ypnIf2WHZJnkbV4=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrJVERkkK3QpV/JJtzLlqYXilpHot56kNWlKFOn EoA6hQJtQmJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCayVREQAKCRCPgPtYfRL+ TjWzB/9sIR7FSDJeXwnyukFUzOBJr7bfsoEhcahavj0YLzyomLlFCppOEYHamzJ0aFR0hKCRiS4 5rvCG7HbKJq5tkU6V3ZUuT3fHPfMmTmqM5BzzpsU+aqEuZGnzT5aEpvN/s7tMYwnzEjHCDTgErd 0GyL+NELg2gaukXLEU/WYqrsAa7Ypz7AkHpLuZxjwKhksgRWiA4x8SYovYbsW0PUGyzlboUPCej 6l46inf1A5BhO/wWlpH6Y4/lprdwD/kJWFEkXtiVhSU4fVbpcTyYx6tA4SlGsUByVgyQWXgdo2v EmkvSBmUl+mHRSftDBC+ZAQB1r5ad7YAbhvtlTKHELk9RmUU
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

There is only a single supported device version. Hardcoding that instead
of using multi-device support via struct of_device_id::data slightly
simplifies the driver and reduces binary size.

bloat-o-meter reports for an arm64 allmodconfig build:

	add/remove: 0/1 grow/shrink: 0/1 up/down: 0/-64 (-64)
	Function                                     old     new   delta
	version_1_0_0                                  4       -      -4
	axi_fan_control_probe                       1444    1384     -60
	Total: Before=8643, After=8579, chg -0.74%

Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/hwmon/axi-fan-control.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/drivers/hwmon/axi-fan-control.c b/drivers/hwmon/axi-fan-control.c
index b3718a217484..85c9f84bfee9 100644
--- a/drivers/hwmon/axi-fan-control.c
+++ b/drivers/hwmon/axi-fan-control.c
@@ -443,19 +443,16 @@ static struct attribute *axi_fan_control_attrs[] = {
 };
 ATTRIBUTE_GROUPS(axi_fan_control);
 
+static const u32 version_1_0_0 = ADI_AXI_PCORE_VER(1, 0, 'a');
+
 static int axi_fan_control_probe(struct platform_device *pdev)
 {
 	struct axi_fan_control_data *ctl;
 	struct clk *clk;
-	const unsigned int *id;
 	const char *name = "axi_fan_control";
 	u32 version;
 	int ret;
 
-	id = device_get_match_data(&pdev->dev);
-	if (!id)
-		return -EINVAL;
-
 	ctl = devm_kzalloc_obj(&pdev->dev, *ctl);
 	if (!ctl)
 		return -ENOMEM;
@@ -475,12 +472,12 @@ static int axi_fan_control_probe(struct platform_device *pdev)
 
 	version = axi_ioread(ADI_AXI_REG_VERSION, ctl);
 	if (ADI_AXI_PCORE_VER_MAJOR(version) !=
-	    ADI_AXI_PCORE_VER_MAJOR((*id)))
+	    ADI_AXI_PCORE_VER_MAJOR(version_1_0_0))
 		return dev_err_probe(&pdev->dev, -ENODEV,
 				     "Major version mismatch. Expected %d.%.2d.%c, Reported %d.%.2d.%c\n",
-				     ADI_AXI_PCORE_VER_MAJOR(*id),
-				     ADI_AXI_PCORE_VER_MINOR(*id),
-				     ADI_AXI_PCORE_VER_PATCH(*id),
+				     ADI_AXI_PCORE_VER_MAJOR(version_1_0_0),
+				     ADI_AXI_PCORE_VER_MINOR(version_1_0_0),
+				     ADI_AXI_PCORE_VER_PATCH(version_1_0_0),
 				     ADI_AXI_PCORE_VER_MAJOR(version),
 				     ADI_AXI_PCORE_VER_MINOR(version),
 				     ADI_AXI_PCORE_VER_PATCH(version));
@@ -513,12 +510,9 @@ static int axi_fan_control_probe(struct platform_device *pdev)
 	return 0;
 }
 
-static const u32 version_1_0_0 = ADI_AXI_PCORE_VER(1, 0, 'a');
-
 static const struct of_device_id axi_fan_control_of_match[] = {
-	{ .compatible = "adi,axi-fan-control-1.00.a",
-		.data = (void *)&version_1_0_0},
-	{},
+	{ .compatible = "adi,axi-fan-control-1.00.a" },
+	{ }
 };
 MODULE_DEVICE_TABLE(of, axi_fan_control_of_match);
 
-- 
2.53.0

