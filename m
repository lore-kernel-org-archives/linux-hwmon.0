Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377031;
	b=eUxf57O8nAMhJn96NRFzkPqY33OCKOYHN8XjrBAdMBjjo5PgMlLO3c5AL8MRW1CP2pzH
	 EqlVnM3FN/iMQ+l5z1kBUUaztcfDv5k9REkRttuRh67ORqdfHicnac6P5QufJsXYvpd/l
	 g5bNCW6RspCm1Zc/3BxMYHvUpIP0MU+wy7ccccCSJFmocjWLVEuomRgdl65oZ60mg2EFt
	 pb9WwkJAFQXmEm4yzboz5XAIpIQ5y+G28AZyMfbFI7/nuNz7IWyLKl9Ll+Y+KfZVGpcIr
	 c3CrbxDZUDVQ6rkydd1MyhTKev+PNQA+sP4gGGkcBeR9MJB5sYISnE5px79KZOMQaTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
	b=klp2EhZ8l8R7q0R6qpUBlCUTXHreB1Fn6GVWb7pDU9DcTZoQUS67fHpdfEydygxMUt6x
	 HLiZ8fYxqCicQW6hzb/3if2J9ZO9JGJlG0k+UjzxIuTiN3ScKu+wJCTbawwce5KSVG4N2
	 ufLvNW9/mIgmYicZirMpx8qzTlTD91UnwPEQSoOlwyP0HLVGFI6y7fGQEyehW/YXguJmp
	 +SZrtWskuQHfYuFtKGU9Q6ZV+cZrDjnv4FcColKaZ7+68cQ8qqn+jcgeBTO5Hm/5qaDrQ
	 clTppVOPPKUw/HZ1P/ZFRNqruGb5K5OQOzsBZQxv3+81T1xJtq9YMyqXrBy870+5L+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pgl8DbNQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D52C4606A6A5
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D52C4606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pgl8DbNQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10759785e9.2
        for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 15:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797377029; x=1797981829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
        b=Pgl8DbNQQ881rZf3pRG8TOjbwzCcy8Zqqgh5OoeD51AYKwLpX3LLYSZG0TREPFXLYh
         UbSLhAEb/yoEPxKUibpxmeZZt6YkSQgomL06H0VnzZpdeFXJbWLJM/soX7Nb5DOBCHib
         DB5db9tvxsuWj5ta0yvgXJ/86arNA15fVipeuBUgrc3L45pxm/MM3WgSgHL+bTzMuzpH
         B7X5XZvmTjtXT6HAet2skin8avX4tO9oMgE1X8ettssjkvqQMLqEb1kExqQrN3Se59HA
         jHIG+puhnzSK4lUeS+//uBgN8eJw75FFniajzl6F5MyQ/5TscnmdbgfkBaz862wjrW+Y
         h2fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377029; x=1797981829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N4uR/jhvAlPC/i/SSJTgTKKrum8a9EFMHd+OXSKLWQo=;
        b=jXA8dI3DbwnR+3GUEIASA+4J470q7dmiEHS1U83bRKzdQjQ+vCXNf3jAXurwnFcj1O
         XRXQg+NslwcizzOrGsGMc7hQEqxjFqPxX9EX9MA/DlIh1s2wc3oSXi9MzFSoNAAlNWfd
         HnoS3EaX3p/1+LkjlG/WVr6r1VMqalCvJGL8fQY+jZomYOx1PLiOtiRgVmLVlog85Lk/
         eG0JykQ253xMIo+Fu74+8bRGAXtBJNM41J1SQS8AtP+aK9kk/FhgfZdkSq8RuPCtsiSJ
         T3QnGidqfVChmizMeqhU0JM3SUww66cXyIruuml3vDs6brRk9VLSn5zHGPWvJtrQXsCD
         cO7Q==
X-Forwarded-Encrypted: i=1; AL+hErFgMfzV+hjMX4OP2Wd8/R215oEjGF3YYXLODn7A/rFwmcgD1nDUX68gNXh7wriKmZmhwEFRWxPzngLOfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF7c8ThGHF1vopUyZMJcxWKI0W1gmcYYAxmreWstdT4QiQFSfNT
	LO6Kcnxp8GJALewAhE6lSETgBGM+hwWPE/UVjSlb6icOMKhklMYMPEpe
X-Gm-Gg: AZFdTZfsjramYm4uklx3IxeaibWMKKglDAHBTzNk9McFzGgn0Oq7U4dj0YXU5wYg2dh
	O8+qj/GI3BeA8ppn7FeeAE7wI8ANG/SVYphy2eh44BdfuKDwDZ3w/G2zQEzrtD0yraL9r6RlKJj
	dGdlzjUCvXzSpRgvRL7jCNA2ckF3IcfyJoXC8HyphcWmrTCiJox24mXq8ZWDkwF/mE5a3dk2mRG
	kQqnPN6g5uEr+vZ6+TVi8N68/l3/seUkpb2cIE9Hyb8LS3nsgAPjSBoOUCYPtRrMImUN0DZB5OR
	/11gUizg3UTmBvcQZcav+sRiAvRgFrIOPwlAb3RP/IGcss0NQ+sSpOrC2AyLAsaz4ewUbuPepFE
	Yx5xM3VSEus/EGWkJW3ZPIazh7+MLAGIVHFZ9X/eeIaNE/2F8Z1eOy62BDJdiUupMjnnRyhs0e2
	792w802H2a8WpZ4+G1RONf/RfTIIV2vrPgsfRS/jsdGD2iG54njsUsz1tddRy0jwA42d7/61+/r
	QEOg7n5vCGdGCiM74eI1aJw2V3IZv4kzWjCuDYJRIL4TG2TTrxdH1gh5aEsNFo49lswH+73/fFe
	6rbMRJVC2O4Oy4vSONPxFH3t8SZJgzuhBzqs1WPGvJ/0UkeJAo+A7aKrGfwBuSyaGiFj//bPZWd
	/mh672e6eC9ErPxJLd2TQJ4tdt698esZL9bf5tnl+0pFXoEW+wJ+1nlP4wutm/vLPIinjGOSUkY
	M1CfO+RZNpJjeERuUEFzQUrimpUsgevHdzUFxlVwNCn5wRtA==
X-Received: by 2002:a05:600c:4685:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bd92d0cdecmr13901145e9.11.1797377029193;
        Tue, 15 Dec 2026 15:23:49 -0800 (PST)
Received: from fw13.fritz.box (62-178-148-172.cable.dynamic.surfer.at. [62.178.148.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm119698655e9.10.2026.12.15.15.23.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:23:48 -0800 (PST)
From: =?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Guenter Roeck <linux@roeck-us.net>,
	platform-driver-x86@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Christoph=20M=C3=BCllner?= <christophm30@gmail.com>
Subject: [PATCH 5/5] platform/x86: huawei-wmi: Ignore EC events 0x380-0x385 on MateBook 16s
Date: Wed, 16 Dec 2026 00:23:41 +0100
Message-ID: <20261215232341.2420890-6-christophm30@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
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

The EC of the Huawei MateBook 16s (CREF-XX) sends the events 0x380 to
0x385 (EC queries _Q50 to _Q55) without any key being pressed, sometimes
several per minute. Their meaning is unknown, but each of them causes a
kernel message about an unknown key, so ignore them on this model.

Signed-off-by: Christoph Müllner <christophm30@gmail.com>
---
 drivers/platform/x86/huawei-wmi.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/platform/x86/huawei-wmi.c b/drivers/platform/x86/huawei-wmi.c
index 6aac80e38cb7..3629d308acaa 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -66,6 +66,7 @@ struct quirk_entry {
 	bool kbd_backlight;
 	bool fans;
 	bool platform_profile;
+	bool ignore_ec_events;
 };
 
 static struct quirk_entry *quirks;
@@ -150,6 +151,7 @@ static struct quirk_entry quirk_matebook_16s = {
 	.kbd_backlight = true,
 	.fans = true,
 	.platform_profile = true,
+	.ignore_ec_events = true,
 };
 
 static const struct dmi_system_id huawei_quirks[] = {
@@ -1162,6 +1164,9 @@ static void huawei_wmi_process_key(struct input_dev *idev, int code)
 		}
 	}
 
+	if (code >= 0x380 && code <= 0x385 && quirks && quirks->ignore_ec_events)
+		return;
+
 	if (code == TURBO_EVENT_REFUSED && quirks && quirks->platform_profile)
 		return;
 
-- 
2.56.1

