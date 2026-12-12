Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.209.137.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797069674;
	b=GjJtG40B3+3blMUNY9bG2WMxMu/WT+N4V02fUS4dE6u+wCaxcqIDw//0CDQtLHdig8Xx
	 CXmV+0Tu0xdHN4AD+0wNFKpu+kqkVz1gqeyhNI+mM6R8YmOVvKNFvpfdlz9isJKaw7kon
	 Rh8uJRNeWil48cIoshE5EjUb2QbtBm/x/8HpFrPdkQzHHhLkIT+9W7xJ6e9RUEi41HmJE
	 PikOO+KgmnSCXHJxmlMpGpVqhGsk24nBgiMCdINaNtVLyGc4EERdJ/Tm0LEZ8XtcRd1TZ
	 qjEpbS/5un5UlQSyWPCjPHMP0tt7b9TC3a155Qei+a9iKiYWYSJrx+Pxdbm4XNpz/nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797069674;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Filter:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding;
	bh=XNfXemxorXwKnJK7UeAOQodMEuw+of0jqGxKOf+/+lQ=;
	b=n8KbJErOSOXaTOzcH8RHU4/RePm5QdQS75yDK/gZx3FJHyIVNBgXfn5p47OFGTNUOOhp
	 N2nLoQ3Gf2x1sW7qWGdT6BALWSNPEeBUJ9mGxVDwahJ79MH49IJPhEus72i9uusEffm2g
	 a6nS6Rpu7jTxeFwZMkJDEDUc1UZeghuMHvkFVz6FRepswAnj6qugCY+nFsAENpp0eXdsQ
	 CgqKFTF1gt7BG31LFiPxHYCjTc9StxU/fP0Ez3tuDznVBpONoFA8Rbu+bDBbI1n/1t7Jg
	 t3GKaVSRrGQ8HSGBIbPVQCAd50glsp4OznJmzhpw1XAdqOAM0sNyyTqri9ZvSC0vZ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vivaldi.net;
	spf=pass smtp.mailfrom=vivaldi.net;
	dkim=pass header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b="FZB/jQyQ";
	arc=none smtp.remote-ip=31.209.137.12
Received: from smtp.vivaldi.net (smtp.vivaldi.net [31.209.137.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAB46606A31A;
	Sat, 12 Dec 2026 10:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAB46606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vivaldi.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=vivaldi.net header.i=@vivaldi.net header.a=rsa-sha256 header.s=default header.b=FZB/jQyQ
Received: from localhost (localhost [127.0.0.1])
	by smtp.vivaldi.net (Postfix) with ESMTP id B0126FCE1D;
	Sat, 12 Dec 2026 10:01:11 +0000 (UTC)
X-Virus-Scanned: Debian amavis at smtp.vivaldi.net
Received: from smtp.vivaldi.net ([127.0.0.1])
 by localhost (mxo-1.viv.dc01 [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cDaTX811ZjKS; Sat, 12 Dec 2026 10:01:09 +0000 (UTC)
DKIM-Filter: OpenDKIM Filter v2.11.0 smtp.vivaldi.net 78DE5FCE25
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vivaldi.net;
	s=default; t=1797069669;
	bh=XNfXemxorXwKnJK7UeAOQodMEuw+of0jqGxKOf+/+lQ=;
	h=Date:From:To:Cc:Subject:From;
	b=FZB/jQyQ7dpa3nG20iW4CguG8U5TxV3u1hDHx2tjiCMS3PB8jUnVQ/oXyWWefSQIa
	 42fqsbQh6V/phWGqN6+QQjSSL6bs8AKc0xeXBJFeinR5vYYFl47zmQQmhm5u1kNPvU
	 5NwNvYntmTroO+MDNaOSBV/mDH1ZjoZ107O/YIILHjxEEyUlpxExpUdqw0+JAzVUx3
	 m3htsdIQp88vCdvOVgPWfeQJzknNzwA6hhjgVy/0RhHFqBxCKr6oHrA8ZGEGX1G9AQ
	 uKUwjqzCz1NFqVqVBG+Vau54XvKHUfbb73//Meg5qMeLQf1jBd++sSfoUNK7nG7qVu
	 aIrJcn/HMItFA==
Date: Sat, 12 Dec 2026 10:01:09 +0000
From: =?UTF-8?Q?=D0=94=D0=B5=D0=BD=D0=B8=D1=81_=D0=AF=D0=BA=D0=BE=D0=B2?=
 =?UTF-8?Q?=D0=BB=D0=B5=D0=B2?= <mfthesun@vivaldi.net>
To: Hans de Goede <hansg@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?=
 <ilpo.jarvinen@linux.intel.com>
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>, Guenter Roeck
 <linux@roeck-us.net>, =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>,
 Fuwei Xie <12313607@mail.sustech.edu.cn>,
 platform-driver-x86@vger.kernel.org, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/4] platform/x86: huawei-wmi: add refresh rate toggle key
Message-ID: <063be69bc6cc8de0db58b2fabad44496@vivaldi.net>
X-Sender: mfthesun@vivaldi.net
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

 From 836aee0177f61672b38c1bb978c8aa33aa829390 Mon Sep 17 00:00:00 2001
 From: Denis Yakovlev <mfthesun@vivaldi.net>
Date: Thu, 10 Dec 2026 09:20:41 +0300
Subject: [PATCH v4 3/4] platform/x86: huawei-wmi: add refresh rate 
toggle key

On the HONOR MagicBook Pro 16 (2024, DRA-XX) pressing Fn+R emits
HWMI event 0x2a7 to toggle the display refresh rate.

Map 0x2a7 to KEY_REFRESH_RATE_TOGGLE so userspace can switch
panel refresh rates.

Tested on HONOR MagicBook Pro 16 DRA-XX.

Signed-off-by: Denis Yakovlev <mfthesun@vivaldi.net>
---
  drivers/platform/x86/huawei-wmi.c | 1 +
  1 file changed, 1 insertion(+)

diff --git a/drivers/platform/x86/huawei-wmi.c 
b/drivers/platform/x86/huawei-wmi.c
index 19c3bcbf3..2793dd541 100644
--- a/drivers/platform/x86/huawei-wmi.c
+++ b/drivers/platform/x86/huawei-wmi.c
@@ -104,6 +104,7 @@ static const struct key_entry huawei_wmi_keymap[] = 
{
  	{ KE_IGNORE, 0x295, { KEY_KBDILLUMUP } },
  	/* Touchpad disabled by the EC, see 0x283 */
  	{ KE_KEY,    0x2a3, { KEY_TOUCHPAD_OFF } },
+	{ KE_KEY,    0x2a7, { KEY_REFRESH_RATE_TOGGLE } },
  	/* Keyboard backlight mode changed by the EC (Fn+Space) */
  	{ KE_IGNORE, 0x2b1, { KEY_KBDILLUMTOGGLE } },
  	{ KE_IGNORE, 0x2b2, { KEY_KBDILLUMTOGGLE } },
-- 
2.53.0

