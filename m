Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377751;
	b=lQs8784McOEhkb5F9rr6Gy2dgnXRztTY6qMAITZNJk6iYR+X7g5wxPrOp2ihrRj945UH
	 oBNoNj19Gw7EIfQLmXyie/LMLJiOTtx/xiojzDMPW7x60ngxNVb2e1fzerX4itqWIHjrp
	 /TXtG4jtkkG85aumTF1MvCBlAvy4ZGvKsBD1e7uhbyQpRlCo3lnjo52rNWvCJX8j7bD9D
	 2i4zbMDUN55DH/r7D5SBK/wsz/1YhhcvE84lJHZstVQTHD8v/Bywqns/Vj0J1dMPKBWjY
	 yWusNOm1vH719kFfiTvA8goNB4WlTOIw+l7PCZIA9QDuhy3yR40Z5cytr79YdA691KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377751;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Eic9VcLhuD2vBIKOBYbW+ueoJ1QqLI513Tw0nXPWEjw=;
	b=5d3wXTTclueqi9kgRm87saFDq5PZl2l92MUS0jPtTJ/fObA/8+QrOS8Wwg/Tbikil0mt
	 bzkFt33xs7mBcYfDIp8pcgl1gp3aTsLq115mXVNBcfulyrGcFfgfLek/m8ic4RshLuizB
	 O5fgU69vxnmNYIuVCFe5zpd5qeOA9FM9bjlfvlMchbGfcv/cBWcabu/1A/6XHGlJhYz8l
	 3K9NHxFlrf5GfeDuJSxtfFR3uwZE1paupfOuKaumyAoB2tCbJoqeNB5KN1w/m+IExNU4k
	 NNd6ST8dHL0F6OYpqpmUZOtAFcjHsnfLc2mge1lE25aYJ5+nH89xLztGHtc8DjLLouQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZViYZLKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7DF606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 23:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZViYZLKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087EF1F00936;
	Tue, 15 Dec 2026 23:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377751;
	bh=Eic9VcLhuD2vBIKOBYbW+ueoJ1QqLI513Tw0nXPWEjw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZViYZLKX30oSW44O5E7OvB5S/kszyGtjnnDwzvOctt597IjzzBWKUYID/3Zbu1q7l
	 tyFkPnpbVB2/SLegvAqRys29DQMhsCig5RKloRs8OmbWNGxN+UfjHAZgqM/vxGDo3R
	 a5pwoYes6zJtpkN+B/y4d9Inuj9UwJ+KfyMovVF9V20H1HGPfrsDNS+gBv+WLINjOT
	 V3Ap0WbkjXmMX3jDSg9qwArRh0oUuFojR8NcGuFn2expAKZw/aYBDgXWdWbct8/Z/y
	 ugL74/4jabod6ocKITDhJ4IyshcgD9waRcih0qRZgiURJ3OvlODlxbPdm1NWmcCAaO
	 Nf3TPDXszdRXw==
Message-ID: <sashiko-outbox-271608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/5] platform/x86: huawei-wmi: Improve support for the
 MateBook 16s
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?Q2hyaXN0b3BoIE3DvGxsbmVy?= <christophm30@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261215232341.2420890-1-christophm30@gmail.com>
References: <20261215232341.2420890-1-christophm30@gmail.com>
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
Date: Tue, 15 Dec 2026 23:35:50 +0000

Sashiko has finished reviewing this 5-patch series:

- Patches 3-5: no issues found.
- Patch 1 ("platform/x86: huawei-wmi: Fix stale charge threshold..."): 1
  potential issue (1 Medium)
- Patch 2 ("platform/x86: huawei-wmi: Add keyboard backlight sup..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215232341.2420=
890-1-christophm30@gmail.com
