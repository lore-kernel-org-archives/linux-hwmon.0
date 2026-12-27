Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798409692;
	b=SKs1dLkyjeqCjf8jHhvhXdj95ZWEmtSBt9m8MxxNTpKk9UQ/X6S9IZ+B8BxIHMqOFvmi
	 zHBIalXYSdng+6q/x7dAwgbV9tET3vUaTYxl2IS9mt3rHQ3qMfCvxBkxLnMYQKWXRCVUU
	 cKsbY/xwhMGQ6+4iTwwMWFALQBLSN5BDCRXSBKvZtMALp3O1xp7Vc5J1IAdXd6zVTQMSy
	 tAnSVw0yMOTA0i/KVLnA4O2O4Qp0KBrKxonQcBHSYh14IZyOMQMtAmTEJnI7J2k6IbaUd
	 OCJsf7HfSjhY2ujAOGEuelK+VSKW29p8DfNDjcCSShm8p5rWdq+eUBbAXt9NGUnfnAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798409692;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ORCvIQzRU3a6ntxs/UAHvNmD8TNDLFBkV9GOA7efkh0=;
	b=tKkr/nq32uYmMel+92PnN8Xq+YIKNQZO752uRb+mtFijVBXv8qTpYmIe4Ywee818nwki
	 pGn8fx1Jz1TVGX0i1+qrXu4Jq5uDoyQIwOQGScz5IcD/FgXJ9x0RtOoDxsMwJ0qprJBFB
	 4iUlN+1iyqXbMlqWZXqQb3j63HjatE4LKipXG0VeotjwWy5b0OPguzIidEZZC6fmSAhbB
	 w9JSc1jQm97aL6ei6JsVjXVEkDC1LU1OQV6kUPaj9Dvqa4ihvP9vFBepFQVW0ChRqmAlc
	 sM0u3sEUeQ9aiOHa0mQ+5Gdo/IdXCwa98qbh6mT1K9o2+FtWl3t9DMQQw2kf45g7TgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTL48DwL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCFA606A31F
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 22:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MTL48DwL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E518B1F000D9;
	Sun, 27 Dec 2026 22:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798409692;
	bh=ORCvIQzRU3a6ntxs/UAHvNmD8TNDLFBkV9GOA7efkh0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MTL48DwL2I4Ks23jf3LP3WNLGUAhALoq9gogV24GK6LMEHa6ti1cCshTPNzfswQHv
	 l/T971yWmiPPbdsqustyn/OI2D+OUf+C2R2rcIZu2b/6Y68WYouOuy3vQtBQ4LTQ0d
	 nt7nw0ewpVlT7ddUMqc0Wk0bHvwVWz3SVzSXcA7OoYT/RAIAUB63iM3CrtKMhuyAKv
	 6wZy06nMOu/pbPbf3dzgqvxF4/4zQ2A9uUjE4Ff78RLPPluBI1b+kPaJYaBUN8tHdn
	 QFkilaiZ1IILRJh7JApviFxgoy4/fhDJaBjkYgtMi5nf7FAubASbasBcr3Q7P6K6yg
	 ekbiJCqimHqOw==
Message-ID: <sashiko-outbox-289829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/9] hwmon: Convert nine more I2C drivers to with_info
Reply-To: sashiko-reviews@lists.linux.dev
To: "Darren Horrocks" <killallthehumans@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227220236.12980-1-killallthehumans@gmail.com>
References: <20261227220236.12980-1-killallthehumans@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 22:14:51 +0000

Sashiko has finished reviewing this 9-patch series:

- Patches 1-4, 6, 8, and 9: no issues found.
- Patch 5 ("hwmon: (thmc50) Convert to hwmon_device_register_wit..."): 2
  potential issues (2 Medium)
- Patch 7 ("hwmon: (ltc2945) Convert to hwmon_device_register_wi..."): 2
  potential issues (2 Medium)

Detailed reviews have been sent as separate replies to patches 5 and 7.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227220236.1298=
0-1-killallthehumans@gmail.com
