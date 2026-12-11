Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997415;
	b=QMdcOoXWilAbgAkW25uZSAqdnumdFF5xCzyXfhPVn0M6t2EERTX2K39v1g294Zdhj846
	 ib1bDZr4hZXC9csORAxwjAaLvUqzS5qFIT0Zk/v72LjmZXyESBqNOHd7jlrW+gPFYZUXq
	 6M/hrkHaI+eHFW+kQNqUz1dRpq0CxRlzo1jLpPgw34EjJdEgvSpq99jqo4DcMU8d1TgLb
	 xKv6DvnieQPd7dyLsPrPth7Oy4gE1V33KsPdB1PjWnJvt9Iv3//tSkimXsjC2s34tscEz
	 gcvy42JVbCBNl0bvNqO3k5BpEnAuLf3QdHQ7wrp8IRDgi3Hi9mh7IIXLKy2OOgFQ5+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=msuHfBc5sJG81B/FW1sZPuAbQ1TVGthurkXETgUHqpY=;
	b=mmVWPSTye2ULwqrLXdZ7Cn8wxUMbxB3k8a4H5E9w+jfxVKOa7PFabNujHgcWu/mATJ7Z
	 X7nU3lURk8RM0J7alEcrT/S4pJiW/gjJO1CIwukvKgr57UgXTj1k+ts/n91qW8Vg+39No
	 HZXChndLDTrHHvtSLFY3UOYZ/LNvNcZvBZOFi3cbUgaPfwGao0QwW078vQImFjJSETP9a
	 RWmFNsYsHJCd5JV92ZmAa0OADSS8xOhDdhNjBIjAX6UgxqfM8zhXuY3Q50j+jpzRwnOh+
	 zk5fmq1ab3LQVYFD2uwTZU20Zgdk60Wy3/Pc2HgsqcxBsRRF+Yad4hx8aB9lOk/cslA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ho/V+Nqk";
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF61606A31A
	for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 13:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF61606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho/V+Nqk
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f14dd53363so2463025ad.1
        for <linux-hwmon@vger.kernel.org>; Fri, 11 Dec 2026 05:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997415; x=1797602215; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=msuHfBc5sJG81B/FW1sZPuAbQ1TVGthurkXETgUHqpY=;
        b=Ho/V+NqkewYwIlCLsRCzxWwq0vMZec4O0UEH0dvJG2wrFPi6T/PVQ4eaJ69L6nv7P2
         2rIyVr3aiHuM8KOdZStMgOmsAKQ6Mago5m5ahgqfLFMiLwhHVA+l6ZsWuXIX+Cv4RUSZ
         d3rOkUKyjrBKGa9uNEthjfCrGAgYq/+ekexCWd4I2rrAkZ6FGB7WJRdnwXT5ISjaoO0T
         nPwiZ+szY8zz/xtuUuVvAaKsAepf/2ls1bqEdbe0ufJyK4YJeUHG6WHn1rYrwIWlw3C8
         JCqTVtom2BmqKER57RsKjHqYHzcIr28oCloIPLPHONKyoxoVSohi+6ZSdXPkXBuY2ayC
         CxIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997415; x=1797602215;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=msuHfBc5sJG81B/FW1sZPuAbQ1TVGthurkXETgUHqpY=;
        b=1TfW0iCR1rN+KQcnugOAxR99AsbTAS1UoddAMFQR4tlt1LVhCHxpIrvO1RbZCKG6r4
         1F/+RYGTBLVKTpmS9exu6OL+ChfCcL76NztVBmi4gcszcSfOB9EWNta4vhzZ9K9tbZrK
         LqNsYuf53xzpY+KaNsjFEq+t06nGeR9I3nJ+xh1YwBTG8ZflemmMAdVH6ofNTsOL0an4
         RR0C6fNJmwOeGQX57t+2LwgZcSggeXjhc8ZOqdFCEk/Jilm7Q5ubNXf8SHEoiLidzmP9
         DTELbAv6UVFHnQvf9S4KaKKgXfTomxRebmVqfi+RzjMxqDNgr3I6+7/PpN7/An1L7s31
         0zjw==
X-Forwarded-Encrypted: i=1; AL+hErGI2TLw0MxGomtEmsJwm28cUtVm+4sxb/mW39wMeZrS9WhCSFRBgz0t+WHZL8J7AfaiXxK2WtDsagC99w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFpmc+qCVDS/2vEspkO1SftxE5uJ9dDLxgWFrA6O9uEoAXS0E0e
	QYvNOmr3H0urhYR2gpZzWy45vXZ3NSESwhyg17I8XARcesNEaMeYRO3M5kq3m7SRFSDRZKXT
X-Gm-Gg: AZFdTZc9BTWyFAhFuwinlV1f+Kb929yh6Cvv3ZjJif6FT1xO+E8RL5/+L583Stzocmg
	M4I6uAFsY6AVZaEkho7WP/A60NTfkmsnjF+sQjQCbhDRdV6ay4I6ilhORGS20eb0lsnO9RR8M4s
	8NIs9iJB5bI69BG8tBxk5nddLmiLxRi5cxIVH2JTPlOuOJlJR/HuIFYhCv/AVUL80bMBzYDaCOi
	3fH/114xJf1LRov+WxIbBK+M0PpXJccTZXSaoOcNbZVaeZL3v754gnGeR+jmxaDhdjuBod3ej2i
	RakHj4+yI2mGNbL3TIqTO/SW8kue+5xovjTE9myJe8D6FYp/70PfqnvRP2oJ3frzrHggvN+JXrX
	L8Jv/WLhF+XOKaL+OSdwzIIA62/C8CO0Vsjjb1KVt0Z++8sEUDlnXYN+qhSN6SzmVtNQwtgivvb
	mMMCv1Y0eD6Mi92FBdDxRbzuXXCnk6eDRAnpEXmxzsvGQMGHfBIvVx+34aKuJbEH+Rob9uHCH80
	2fCKcBrw1v0A1X1180W2JrqHdwzAhrXEr0zlMMYRhc9OM4RdX/+FFeq7fP1QQKMj4+NrFF0TiQ1
	xt5Sbq9aHaUYlGFMNuANcDd68rlqc9GPyuA+WKGUuahd/iJjHAI5qQ6xrNc79mRTffvlJnqaBqf
	KzcwHhbWQjkFafYcEBox4eQeH9fw/3vzT2qJaw5Z62XFpvXyCrgOdsPELCs3vUNc=
X-Received: by 2002:a17:903:1a4d:b0:2ef:e20f:3edf with SMTP id d9443c01a7336-2f47bb0fcb5mr27172405ad.13.1796997414387;
        Fri, 11 Dec 2026 05:56:54 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9760e5sm19040175ad.12.2026.12.11.05.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:56:54 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 22:22:51 +1100
Subject: [PATCH] MAINTAINERS: Add Aveline Noir as coretemp maintainer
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
Message-Id: <20261211-hwmon-coretemp-maintainer-v1-1-1aeca7b6cbe2@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw4CIRBErzLptUTBX+JVjAtgyqFNgEmDn2Qyd
 xd0UYtXqXoLFQij0GVYSPDiwjk10JuBfLBpguKxMZmdOWmjtQrvmJPyWVARZxUtp9oCUYfzca/
 h3Aijqf1nwZ0/P/f19ufydA/42oV94WyBcmKTD73KwhOnbbSlQmhdv45beW6dAAAA
X-Change-ID: 20261211-hwmon-coretemp-maintainer-47531ebbde21
To: Guenter Roeck <linux@roeck-us.net>
Cc: Jean Delvare <jdelvare@suse.com>, 
 Dave Hansen <dave.hansen@linux.intel.com>, linux-hwmon@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

The coretemp driver is orphaned. I'd like to volunteer to maintain it
and share the workload with the hwmon maintainers.

Signed-off-by: Aveline Noir <jm5905938@gmail.com>
---
 MAINTAINERS | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..bf51f14b1486 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6901,8 +6901,9 @@ F:	drivers/firmware/coreboot/
 F:	include/linux/coreboot.h
 
 CORETEMP HARDWARE MONITORING DRIVER
+M:	Aveline Noir <jm5905938@gmail.com>
 L:	linux-hwmon@vger.kernel.org
-S:	Orphan
+S:	Maintained
 F:	Documentation/hwmon/coretemp.rst
 F:	drivers/hwmon/coretemp.c
 

---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261211-hwmon-coretemp-maintainer-47531ebbde21

