Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607850;
	b=rpqQGZfBy/C7sFzEKNkVNJsOWWnVb9+8qwgKkzzTSTTu7K971ruw0J3k8+SlR2tJ+lay
	 ocHho80q0RhOVuCQmTfxOAzxynbtIdoxNYSE8OT6G2WH7dm6EAqn+C1A0uRbya8MIioNz
	 hSKiZnri9gyEP8r8dRwsaZGaTCqBemEsqNnnFZ+W8V0pL5YeLoyB6S0aKXpKSH3UiKula
	 jjWE7rznqycHSo+CsqIA992K0ODNWQob/XOORjM2sSXBCDOosyv8V/8A9+ADideSJMvMZ
	 sW70/3KWA4Ln4RcgFoiXIWFd7AlQFY41SBXiisAfRAwITJ0sQvuW1favkp6VTc7nTZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WpjktWVvAqZ/MyPTeQgqWC11ohJKWV56qgcj0fJcP/A=;
	b=Q4Ceuum311ZNyv2p1szR/0igdLyeSbdSEO82fA0rat9dJbS2HE227hq/fhtXU9OkT5kj
	 xwACFWRriibLPMUJjpJLpj0o3NVv2gQmBIl10mObsgM5Ze+9uVtLFUVF4Semis1slONai
	 fTZA+5b2Q5er1m9d3aJZO7F8EC1sGIG4rL1H976NnAjDNVMapKAiNNpZP/VXnwz0fh9ir
	 xEcNLkiWSkX27NAIf+6i/YqZkOqGzY7/K2hcNLfY78JIVs59G1NXD/vclhPZQay6zqKtP
	 6X0vEN2ro3WdxgQ2SpnNM5SRZma0OQgZFzoCXjMH4p68gJpgK69eKEu/aIXnV2kYtIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6I4sWqa;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E1B606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 05:17:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E1B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6I4sWqa
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso21971975ad.0
        for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 21:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798607850; x=1799212650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WpjktWVvAqZ/MyPTeQgqWC11ohJKWV56qgcj0fJcP/A=;
        b=J6I4sWqaYa/GElkmthCvFrFTE0GpsgXJlIG0QwJR5d5WJRwWO6DY2clpH0sgRHw08P
         nCJCSH0NlZzYyncezmYGIRBkb8Fc/fKOvqcYtnmhPTd99GHISK8WiyzQiehJ5D+Ahsby
         WSju+PbKSeq+21LXtqJLpGZC0wfP0/COpg73pHRX7PvtBMJXaA/bPGbYvlHrR1RI6br9
         qN898yQVI4VZCKOHQmVwWWl9+eAABW8d8Flp9jvRm7DmPtXnSsUILCzfrrQGmlWDb/bD
         umOtbx8fUd1R8Qeevg0g2Q+dFOn717Gn4baCN2X1BqjL5dQuK27+9WqVJhekGD77QzhF
         RdWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607850; x=1799212650;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WpjktWVvAqZ/MyPTeQgqWC11ohJKWV56qgcj0fJcP/A=;
        b=ZchOKkNBRMAt3Z0o4YHAcBhuK2PxPuNrr2X9jCZoAInuip1bE43oyCC9XXjBK06+PF
         g9jSKkGaEwsBkK0mcvw1DY/cCNX6ZxTrmyoyOHR+M2+yyldOcK90kUnt85ck098b8nbh
         ifVy70M6+HAZjAm96gE912peJtb/aoA5jD0ekLmDODiuh4CGAsMUl5vUEW7mkUCiACKQ
         HaM/dCGgtD5C8+b3y2Ug4517KwHQZ8ilaXVc30HHbis0WIzawWuSy7GwgtZyGAqur1RJ
         tFxFxet2JlBYso2Z389yEpoej6O2jJeLd6zekPlECu1rikXt3cytmFRErYXUwCtR/3k4
         4N2A==
X-Forwarded-Encrypted: i=1; AL+hErFUkkDVQwSV0hsS6JKRaLgwFehAVGFRpYY+Q/TgksyDzphTZA5yKf+uQD5O1wTml+3FhsE0O3r1U3jFvA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6bpmF+XQm87R0kdzil0BOmN5vCkr3V2+IxGzx9dZgM/1WzlbQ
	xnhwDsIUZS1UX99X4aiI4P47dAcwbiSe029MQermnPY+2NQuY8ifolrG
X-Gm-Gg: AZFdTZfEFskd66nSwa4E1RuNeUPRzznIC7yYLP0EagNID0rKiFGFZcWRW07tnSZi672
	JCiUZCEGHlas98fDAmnc0v/NoIZifwmaF+SAcpiKOn8kNxPfwyE+31IRLFN5u9Vjqw5AuA9DFmr
	Hnqx/jUiDcCp6ZXSon2t1N1hhQcgdZRTHtJ/AgDHcserO/Z4QjhR2jS+i4X5WiQSWKf/hNrsi/C
	STpTJ854yN/XuaIJF2cQ9zfAkMMeFSj/Cnum+mQbQE9J8xjpPNQ9c9/zWPiz+x7IJdjQOcNbiBi
	UP5LDO+bouqGQ0rGzH9mUfyLIikaLwxNwVh5/F/OEtUC62BP2DabaSwSuPyTSJh7CDFcY4vd9O/
	anLfQHfblGuFuv33W7oI76xMxwnmArpEQL6H0dtlrwVnpdYLwh7O+VAThIDAn1Jl8/UqvDZrDqC
	CB7NzO40eDROg75sVCfARQIGl2kZT5iEmSKgAzprfwmfotQW1z+45614VDyJVw16gHWcu5Y6RkA
	x3shA9dZm0xmYv17YZqn/n8N3ynyAnjrxHFn1pO3d0STyTviv1snW1RAEre/x6WKwnVVmdZ0YDA
	8sg1Z33SOm77862xEY8uRP6aXYWPn2s1yDVG38iplk6UdW9BaPpJagY1HIy5/L8NhJynme+LkoZ
	eZJUGE6yTPTYaLRTZM/z3lQ==
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr221255735ad.27.1798607849740;
        Tue, 29 Dec 2026 21:17:29 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac1:7680:450::57b:20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm213627485ad.49.2026.12.29.21.17.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 21:17:29 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: Andrea Merello <andrea.merello@gmail.com>,
	linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH] hwmon: (stts751) Use the second high byte for temperature reads
Date: Wed, 30 Dec 2026 13:17:20 +0800
Message-ID: <20261230051720.16346-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

stts751_update_temp() reads the temperature high byte twice to detect a
conversion between SMBus accesses. When the high byte changes, it reads
the low byte again, but then combines it with the first high byte.
temp1_input can consequently report a temperature corresponding to
neither conversion. For example, a change from 25.9375 to 26 degrees C
can be reported as 25 degrees C.

Use the second high byte when converting the reading, as lm90_read16()
does. It matches the re-read low byte when a conversion is detected and
leaves readings with equal high bytes unchanged.

GitHub Copilot found this issue during a source audit and assisted with
the fix, reproducer and validation. A scripted I2C adapter exercising
the real driver through hwmon sysfs reproduces six transition failures
before this change. All 13 cases pass afterwards, including steady
readings and failures at each temperature-register read.

Fixes: 7f07ec0fa17a ("hwmon: new driver for ST stts751 thermal sensor")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 drivers/hwmon/stts751.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/hwmon/stts751.c b/drivers/hwmon/stts751.c
index 7055102750..4f45b9ae5f 100644
--- a/drivers/hwmon/stts751.c
+++ b/drivers/hwmon/stts751.c
@@ -192,7 +192,7 @@ static int stts751_update_temp(struct stts751_priv *priv)
 		}
 	}
 
-	priv->temp = stts751_to_deg((integer1 << 8) | frac);
+	priv->temp = stts751_to_deg((integer2 << 8) | frac);
 	return 0;
 }
 

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.54.0 (Apple Git-157)

