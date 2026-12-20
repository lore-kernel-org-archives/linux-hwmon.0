Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.18.0.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795341;
	b=CDQHvjS66JBfoNkm7r5sACcZtujEXZPopuNL7o79+lyQrMEbC//wToG/Soft0mDs5cLO
	 61ZznPcS65kVGKkPP1ek852o2NOllIKE/T3KSBfv1edsMIXGIYwCD+z4hxSq5P6cUrrMw
	 /qznhHn5XoOZ0Ll/ydirBBHuXVXQiUeO2PC6ujqNeeVJ2BQRpVL4s4/G3ViCFqH3ZsOHB
	 JNvJuRum9+QXyGVp9ce14uXydzfzqfBQVFwRUJH6F63WxdPsCaXSQ1LR+4ERoX10YBBS8
	 0ZV1wBIrP/6xohkWISb4+WHJ0HrUYeylBbZUpZbJVwW4mIzCKoSVmiokk8h20iRu03w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795341;
	h=DMARC-Filter:Received:DKIM-Signature:Received:X-Auth-Info:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sP5md0exBJK7eiIW95yY2UVGSGc0ZCbK3SkxWNT4Fms=;
	b=JNhQ1weH+4GNULJ2NDEd0q6QcyfD8JcumRuy4bIs2Q6STjZWh4QyB8HAhGnbHHOXISJH
	 K8hdkjBmT7GvPkdHlFIYF5gKlRgBXortTX3wRvPULgtMJ7std70sy8mKjtSYAdVMd4k3v
	 txExGm1jwenmSCcsT8dL7p4qL/5vcs9LusQ6E7cESWRyx5MlUyWbgegXYFvvmC16dVoxK
	 FPrcK2Xd1wWzFjtPGgGzm9ryRT2HpXSRCouik9pAhdQuTR92le/NWZ8V8MzromSoQPuwS
	 poKIFDGRvqqPOBVPdJ7wns50fjBwlZLkglFD4wdtNAeeK4iuP+Hm3SUcdiEFRW7qjDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mnet-mail.de;
	spf=pass smtp.mailfrom=mnet-mail.de;
	dkim=pass header.d=mnet-mail.de header.i=@mnet-mail.de header.a=rsa-sha256 header.s=r1 header.b=QHYIs4cq;
	arc=none smtp.remote-ip=212.18.0.9
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2A7606A31A
	for <linux-hwmon@vger.kernel.org>; Sun, 20 Dec 2026 19:35:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mnet-mail.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mnet-mail.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mnet-mail.de header.i=@mnet-mail.de header.a=rsa-sha256 header.s=r1 header.b=QHYIs4cq
Received: from mail-out.m-online.net (mail-out.m-online.net [212.18.0.9])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jss7635pNz1r6n0;
	Sun, 20 Dec 2026 20:35:30 +0100 (CET)
DKIM-Signature: a=rsa-sha256; bh=sP5md0exBJK7eiIW95yY2UVGSGc0ZCbK3SkxWNT4Fms=;
        c=relaxed/relaxed; d=mnet-mail.de;
        h=Date:From:To:Message-ID:Subject;
        s=r1; t=1797795330; v=1;
        b=QHYIs4cqnFPKsMNVu/BzTd/8WVRuDFkb2v/NaVFk1UwvsUKpGdRO4dOlHAYTfGZQ
         4Jg0ju3nby+r9PAGNhIwRJTswQCYrcxJluda4GUsYK7iI2gvTP8zm/qu2fvk0us4
         Peitbv/a8KqilNsEPO50r7ZbPt/rjxspLcc9EMDz8IzgFPgOUaWfbvWXozRmzfmg
         wb1CIzS/M8+2cX5ht7uXPlQ81HCreHNc6PQbcz436E/X2swNi48+KFsdOCUngbyA
         bXaZthRaOeYENQNCkuljz1xaa6985ywJYQbr4bQ9KtZrgCl+NFhV7/MGfXvftiNQ
         jMvTcjZxtZBwwbsWKuEOnQ==
Received: from frontend03.mail.m-online.net (unknown [192.168.6.182])
	by mail-out.m-online.net (Postfix) with ESMTP id 4jss760dcCz1r6mr;
	Sun, 20 Dec 2026 20:35:30 +0100 (CET)
X-Auth-Info: ISprRZ0Gv7jguYwG09Vpg/+Zl0cSgltkOLZsTcLEguePQXpnEgwgpRHd5L5G3/Lw
Received: from HeavyHitter.fritz.box (ppp-88-217-66-125.dynamic.mnet-online.de [88.217.66.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.mnet-online.de (Postfix) with ESMTPSA id 4jss755d0jz1qqlR;
	Sun, 20 Dec 2026 20:35:29 +0100 (CET)
From: Tobias Weber <webertob@mnet-mail.de>
To: Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Cc: Tobias Weber <webertob@mnet-mail.de>
Subject: [PATCH 0/2] hwmon: (nct6683) Support ASRock X870 Taichi Creator
Date: Sun, 20 Dec 2026 20:33:55 +0100
Message-ID: <20261220193427.1011696-1-webertob@mnet-mail.de>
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

Add the customer ID of the ASRock X870 Taichi Creator (NCT6686D, 0x1655)
and enable fan control on it. Patch 2 depends on the fan control support
in hwmon-next; the series is based on hwmon-next.

The patches were prepared with an AI coding assistant (Qwen3.8 in
opencode); I reviewed them and tested them on the board.

Tobias Weber (2):
  hwmon: (nct6683) Add customer ID for ASRock X870 Taichi Creator
  hwmon: (nct6683) Enable fan control on ASRock X870 Taichi Creator

 Documentation/hwmon/nct6683.rst | 4 +++-
 drivers/hwmon/nct6683.c         | 3 +++
 2 files changed, 6 insertions(+), 1 deletion(-)

-- 
2.56.1

