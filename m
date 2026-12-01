Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155056;
	b=ePz46idrubMwwEL1RucyKfHzHEcfIoEj8tdnUiAGHyBToo8PmV7yGzy8ccQAYf5HERap
	 GneTaGj7WrCV95qwz0Ii7N/b68JID45RdlOC+7A7lGl2lr1Tyakx6fQJYoVUj6rpGg31y
	 GnXO+hUx7q6w6lOD3F2aG6YQHSlSyyrMpfmi8nlN/YtghKGFbIyWo2DLKhf33wNrmP+/j
	 AbR8Q+4YTX+8z/UwXdSImxC4gRXoMTG2mkk4p9YwCGS8cFxNr7Iz0PtUBZ6QZX7pJS1lQ
	 JLwn18HvJL/QL3JogrU+P3fhIrueQVARzfmECfzCPMOqXb+9t1eTClOD7DwsBXikMrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=iXkCSBjf8rBy6otOOzbFAwBXdHSnTMLw4/TEotrCu5Q=;
	b=VLGaLGwNLj8SsTn6ekO8+PUSANSK6DzkXMwuHsO5V8NCEYvYU2nqwa5eQ3avmRO3cmip
	 SKwQj7w8xb5E//Pq3l9FlHHWEsIClX17aLZ8nNOv3V9V7Tq9dGmBAHQOEvRgLb6BnMCuy
	 KR7w12VUsyTvjbIQHGTTIbRl/jWqO4Yc5W0tkfp/KbhoRAuhivqcHsM1U7lngXol/xgbX
	 Wm4q4fzQ6+h15OLU3iphMrcjHUBmQAC2TTo6g65X1+NG6xBQ1k4gMoBKBmPfyzCsAzvk/
	 TKm/EUIIEbWj6KgMlAPBtTHiOaMgP43P2SvOI8HoWr3QK+cxY+jhrhLJysCT4n1Xwnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9kNOUfk;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF63606A320
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 19:57:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF63606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U9kNOUfk
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-91e8a05ec5aso158219046d6.1
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 11:57:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155055; x=1796759855; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iXkCSBjf8rBy6otOOzbFAwBXdHSnTMLw4/TEotrCu5Q=;
        b=U9kNOUfk/DjtKDCUrVtBe6wIqO6IsR6ix9QCv8ahfiqwHUxqtRMf2zTuh/xiDL5Kh1
         7CqGlxtjVgqXG5BJr1aiXyZxDqNI6h0pyac3kUiy7AdDpUIA54nS42aPKbrm0Hc/NF0D
         m1+KaVzaFDBAo+7Ky2Cp4j7Mb+s5pRaVpm0Aj9kkTqKkEsod34YGUn7vS1AtzIDci8Vf
         3k1FJrabrmtch8jKHdS5USQWIQ7wHLD2JVYx6ZcJ4XKiXJar/eFbFLzNX1iLEABDMChm
         mOQdp4a/cAdVnpw0k8dx8i1Jc4IiR+bVDi0yr9BGKjnrz4NCnHGxNzosTh+R7plQIYr4
         Bo/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155055; x=1796759855;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iXkCSBjf8rBy6otOOzbFAwBXdHSnTMLw4/TEotrCu5Q=;
        b=BvR0ALASqNi3vQKFhwEMu0myCJwzGG6OZblOwjSAuNAXc/sMVbAOBcV//uoKe5KSVB
         cCN5Cz4LEokFDyin7qZ/tu5KeZTCtWJG0TjCwPHGjDeMtmihr8LvJFb3Ux9JF0c9dE3G
         0Rx/XSbK9tyFex1aYDeJPTt0NUAOFnMYIRPaOll9hOhlm6UKKvoivxEQ7wUYpsE+Uymy
         0BmiMCvhPgCGTCJbXaKzluqEwKxABt7bVA2YbcGpZpS/OU2Oy+xXD6uc4PY46EoMJZpG
         eWtMuUHcxtzKdqylfKD4nzLPvFJzrLzLQAOsAgKgoQKfyDlsC9vpsaKgWFAgfm2ionnV
         aKIA==
X-Gm-Message-State: APuU4Z+fcwj/ZjG/UPt8W9QStE7cMeR4TH0Xd2ZYtMpC+cQD7oSBhrp0
	2xOBSHYD2vhx2NPqQyYHE5yS33x9rg1lfQv2FGS36hf3mWsnzZ6PoMD5nIHLdyA=
X-Gm-Gg: AZFdTZc7TI5AK2NKFsj3rHebxrmahbVFiwdO/7A9SkAzOqbiqDpYVJ/mBk/LbeOtaa8
	uOk4K/Fy4+FryZEzCk6gKDPDzen4IVYDHNZmU6+cbJBEXUqYttJ0fs73HCFkMje6J/cenfaQ+rr
	u1Jp0H3i24WCTRYBlsyDKOK+MweAH3mLVPd0yIMUgg3F8PWZgkSOk9GUcVAvR6kmkeE0OrRPEz5
	69GEwn2BvUlouksve+i+uVJHhSqSKKJBlCWCvfGrvnxwwC4LGqxe0GTeauU8NfbaiinExYFulAb
	3NymSd0z5IXAqLZlMDsQ47uca6B7gJtAEy71JJd9mCr2+rcVPgptLue97TCwsihMY/YrXcO+Nhd
	ihJ1hFLReOV16IZWYPZ2BFAxHfVfi3W6JeXi3uUsI6tpp0so+3TfNoppovQS4vvy3rG9JCUcWA7
	L8vwya2sDSeOZnzmb6HdNiNvlRnXmSv657bV+plX23ACuRf6U8sZEv353xqeQIKjE4IKYCJyOTc
	fT0wnYw1eouqDLKiSsmoNDpSwAIhqwjlkgrZj9vqkIQwvw3s+QcKCiDArtf1RBTUBsLryJxtaec
	zdHR47lOD50IIpHkmpVSwlpBqg==
X-Received: by 2002:a05:6214:2689:b0:921:7f26:97a1 with SMTP id 6a1803df08f44-9217f269eafmr417566156d6.16.1796155054753;
        Tue, 01 Dec 2026 11:57:34 -0800 (PST)
Received: from gmail.com ([2a0d:5600:24:6::11])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347966desm328129296d6.3.2026.12.01.11.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:57:34 -0800 (PST)
Date: Tue, 1 Dec 2026 13:57:32 -0600
From: Kyle Meyer <kylemeyer0000@gmail.com>
To: linux@roeck-us.net, corbet@lwn.net, skhan@linuxfoundation.org,
	rdunlap@infradead.org
Cc: linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: [PATCH] hwmon: (nct6683) Add customer ID for ASRock Z790 PG-ITX/TB4
Message-ID: <aw8mrCT3wFLjeKFc@gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

ASRock Z790 PG-ITX/TB4 uses an NCT6686D with customer ID 0x161f.

Signed-off-by: Kyle Meyer <kylemeyer0000@gmail.com>
---
 Documentation/hwmon/nct6683.rst | 1 +
 drivers/hwmon/nct6683.c         | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
index c47b0709c5e7..afbdeb3ac33a 100644
--- a/Documentation/hwmon/nct6683.rst
+++ b/Documentation/hwmon/nct6683.rst
@@ -66,6 +66,7 @@ ASRock X570			NCT6683D EC firmware version 1.0 build 06/28/19
 ASRock X670E			NCT6686D EC firmware version 1.0 build 05/19/22
 ASRock B650 Steel Legend WiFi	NCT6686D EC firmware version 1.0 build 11/09/23
 ASRock Z590 Taichi		NCT6686D EC firmware version 1.0 build 01/25/21
+ASRock Z790 PG-ITX/TB4		NCT6686D EC firmware version 1.0 build 01/22/21
 MSI B550			NCT6687D EC firmware version 1.0 build 05/07/20
 MSI B550M			NCT6687D EC firmware version 1.0 build 05/07/20
 MSI B650			NCT6687D EC firmware version 0.0 build 09/27/22
diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
index 3e8c4db0ce1f..1f3ae44e6f97 100644
--- a/drivers/hwmon/nct6683.c
+++ b/drivers/hwmon/nct6683.c
@@ -184,6 +184,7 @@ superio_exit(int ioreg)
 #define NCT6683_CUSTOMER_ID_ASROCK5	0x1621
 #define NCT6683_CUSTOMER_ID_ASROCK6	0x1633
 #define NCT6683_CUSTOMER_ID_ASROCK7	0x163d
+#define NCT6683_CUSTOMER_ID_ASROCK8	0x161f
 
 #define NCT6683_REG_BUILD_YEAR		0x604
 #define NCT6683_REG_BUILD_MONTH		0x605
@@ -1250,6 +1251,8 @@ static int nct6683_probe(struct platform_device *pdev)
 		break;
 	case NCT6683_CUSTOMER_ID_ASROCK7:
 		break;
+	case NCT6683_CUSTOMER_ID_ASROCK8:
+		break;
 	default:
 		if (!force)
 			return -ENODEV;
-- 
2.56.1

