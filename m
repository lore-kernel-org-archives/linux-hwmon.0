Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795929113;
	b=FJeAPGM6O4/l+VfiU8NIyuL5H7Kk3X3WyUobOS931TB3lCHfSexcfLwxFFD2y6AAH+oc
	 gX5ztNb2/9G45v8CZ5dgVtGklSwGswQWl/k5/AGQ05iXrVCQnayx0hQ11euWkCypgr3RU
	 WsXcQNtc00lSgQWEpJqKanE4W2AJ3sw5NZdjFKXCqS6h1lc1qrM1f0XgMGYGINTAUzAqb
	 +lfXAy8Ef1t7++MTGbINy9kvpoqZecMFC1pdpqhczvCRoXF0d3NNGcMGmosp96+cSImXZ
	 F6Qp9mC9UdOt3wblhvQcwzIodMBvjKBxceL+OGUvdTFAIzp38DjpFbaM9lN0lzshElA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795929113;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
	b=pgALEb6jtC4SbG7Mf4D2d6pUgEdWvtQ03jx6oCgXwngZarvdXg+058cUV6UjOoPDhZpK
	 4sko2RIkTFqNBXMTipGDVyLnG2zRQuH1FOp8/37bH6eWeDrPgqumdXDzb5vGPou982g8L
	 1SK/L9OAu5/uta08OutRysrtPGjFV1etBqwiRxYC0wvEmh6djHt3cF9PIGY74ZhSwrRYn
	 Qf8IpXJhGQaS5WF6/E4WTJZ44P/DL5xPCGFxbOsRzJ7eM19hBgQDOJIgDUR/m0QHV+qtm
	 a/tEorwchURVTqUVtL1t4fOVPYFo8JAvK84tAZXZTQALaRCx3EYSorrKejrnZYYfIqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pquOkONK;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37765606A325
	for <linux-hwmon@vger.kernel.org>; Sun, 29 Nov 2026 05:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37765606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pquOkONK
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f0458cc9easo73274005ad.3
        for <linux-hwmon@vger.kernel.org>; Sat, 28 Nov 2026 21:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795929112; x=1796533912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
        b=pquOkONKkIyaLTb1sbFgzSXqJMBFQ+RUsVsbwlK8iK5RGYNbaoGjwcl8GQuI0okWWm
         1GXgOHBF2vjjpZag14jUJdXl8STGu7sboAVpGJ9nvOoOBYSktKl+UDWfRG7iSTr4SFvN
         44HzhaY5vTnN8BiKyV63YVVHNj733jLNC6pFO5vxN8l/Pv3FDoY+GtsvJsSMPrOI4c/a
         kIJnZLCmCFIhNTmcjKKPbeJLyF8EgoL0r27GF+F4XkhaZLl/qrorP0MMHn2YYKDNj9tu
         NVErFkR9XmFbwTpwNDYyvnOohXCKwHyGAr1vFLaWqE/2pEZHFq5IiO7PSvbR8O5VmOfz
         K4LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795929112; x=1796533912;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dd0WluCp+4FubnS0EbppjijqyWe23eBYa/ZEXqQ+/GE=;
        b=Vqfk3X7xT341+PgSeQRHfsFi19SG2eDikxdmVT1rJfT8wrzCYcwpqANgZ37HrZjHJ+
         29TjwnePa6EfviC7H1tnCUz44iFIeTgErGo5iIbRJOOBVKH9q2ewuvN7tfmfbvHp3G5y
         HhGpRsZduyMrJo7L6my5EeufjlR5lMZnsRAzuISeTHKyXP7jaJX/mtf3AnHzfPoAD/Bc
         EtsMDoqeU1b+t/MTE8NEbWFywiMcsbtjOnGOq7zwHYUInecrUZAc122QDN+gr3rxfeGp
         iS0WQCCvaJEy4eiye1Q1VLZCWp9F1AhiDmGehGTLr+PekEjZQfnOGrudDw4qVtgJHePl
         qDjQ==
X-Forwarded-Encrypted: i=1; AL+hErH0ExlPfCHihMywzt+X2nH8ack3rFnwIVsbLWn4v4GYMvKqsazbrdrd+b7Nje3pI4jDTCwOvjx1Y94nNw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/87AmI0sqLC9Awn5aIKv4t8Pbzgt7SXHPs3LGoyyIG7rYjB7WG
	6NzuCpl+5gMt8BET/cxDGpwLOxfNyMMR83jaLy19rzNm2zgVlrxiEuBx
X-Gm-Gg: AZFdTZcWRzmJHC5cTUThMQZ084CFhEzdRq1429JyvG2WigK+6m/Mn69BAY9CnvK9sqD
	keUM7fDPDhY3GdYB1KcHXRqn2nfOkodv7PqogKkg4X0AaSkgJPLXU8Kuw6QSdoEaznVc5OPdh1s
	N0tPxQ7FuI505T6Ts7uBJ6zR//GuehXkh+cnwcYzSCOX0zpl07JSpzaeCfbjGXWP0fwV3mFBzHG
	61jwSIu133Ii76AuDDLzBMnDAYH59ChvUXnzufnrFHbQ7f1tVldfF6mfojeEod5JkViy113EFVq
	WSBH0eashM30XSS2rALljybnavMRZf7a3J29z3opuhpp6oxrRdrVjeuF9dF7j+ykH5YDEgymFGI
	NNLdjm3xeTI8pQKrWIiDjV+iwjwaWkwLajUAtHi/v7lMoUuRw1v4knKltuJZsY9TS4P0s8yVOo/
	nIOOgcVdOKNPuUMnBlQt3V/N7lLllhAq1WYy3wdLUaAofzaC7896X45fVIs49MBVuOX1QMWlRSp
	Aa82MrmBtQdK6r0r7M0BXL/VGTXvWs/59a+kcIpAEeoqZBKvWkl4Sej2bFQmdjDPtlD/qdtr+gu
	nJFqp38w2/OxGIzB2POO4xGoXhuE1fOo7WiAAFZsqaGeB6M3GtYMXkEiIhOPDGPuX9O0OOjhpTr
	lQNEoEw==
X-Received: by 2002:a17:90b:5407:b0:3b3:cb22:72d0 with SMTP id 98e67ed59e1d1-3b41c8fe453mr31375337a91.29.1795929112439;
        Sat, 28 Nov 2026 21:11:52 -0800 (PST)
Received: from [21.0.7.175] ([47.57.232.232])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405d96bd3sm48993705a91.12.2026.11.28.21.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:11:52 -0800 (PST)
From: Vaskar Kafle <vaskkaphle@gmail.com>
To: Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Guenter Roeck <linux@roeck-us.net>,
 fuse-devel@lists.linux.dev, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] docs: fix spelling mistakes
Date: Sun, 29 Nov 2026 05:11:48 -0000
Message-ID: <179592910887.2222.8084251064997207106@gmail.com>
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
Content-Transfer-Encoding: quoted-printable

Fix three spelling mistakes found while reading the documentation:
two in Documentation/filesystems/fuse/fuse-caches.rst and one in
Documentation/hwmon/dell-smm-hwmon.rst.

Signed-off-by: Vaskar Kafle <vaskkaphle@gmail.com>
---
 Documentation/filesystems/fuse/fuse-caches.rst | 4 ++--
 Documentation/hwmon/dell-smm-hwmon.rst         | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/filesystems/fuse/fuse-caches.rst b/Documentation/f=
ilesystems/fuse/fuse-caches.rst
index 0778dd3d..de1a452f 100644
--- a/Documentation/filesystems/fuse/fuse-caches.rst
+++ b/Documentation/filesystems/fuse/fuse-caches.rst
@@ -156,8 +156,8 @@ in several occasions:
=20
 - When a new file system object is created (e.g. ``FUSE_CREATE``,
   ``FUSE_MKDIR``, etc).
-- When a lookup is sucessfully performed.
-- When a dentry is sucessfully revalidated (``->d_revalidate()``).
+- When a lookup is successfully performed.
+- When a dentry is successfully revalidated (``->d_revalidate()``).
=20
 A dentry expiry time can be set to 0, indicating that it is stale. This means
 that a ``FUSE_LOOKUP`` will be sent to user-space then next time it needs to=
 be
diff --git a/Documentation/hwmon/dell-smm-hwmon.rst b/Documentation/hwmon/del=
l-smm-hwmon.rst
index 3e4e2d91..243ecd2d 100644
--- a/Documentation/hwmon/dell-smm-hwmon.rst
+++ b/Documentation/hwmon/dell-smm-hwmon.rst
@@ -180,7 +180,7 @@ models/BIOSes.
 For performance reasons the ``/proc/i8k`` doesn't report by default
 the AC status since this SMM call takes a long time to execute and is
 not really needed.  If you want to see the ac status in ``/proc/i8k``
-you must explictitly enable this option by passing the
+you must explicitly enable this option by passing the
 ``power_status=3D1`` parameter to insmod. If AC status is not
 available -1 is printed instead.
=20
--=20
2.47.3

