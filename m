Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797204274;
	b=hO1mXRASaZl9mG+F8lx8lTwBmLx3PbxhlB5RR/uQQWJEXJDKu8YvAjsjszrPvyFHtBCW
	 kW8YH2GK/LSqRHampffr1cIOxb8fMBkprAkt/plI4Dadc7r2s9Www/tTXrAKnA5kbQjcq
	 t3DVqQDCR5ufcOHfVpb7NWoOT6gZ1nEVNizrl4AYzgiqUMGZQD9ILHDpTXuoj4cmClrhr
	 q3UOxyWQMtv24+V7vNVtNAy3EOP19satNIPri1uTS0pWZpHM3+mFvKWozT2mQZ6RgvVJG
	 +Do1wWZp3a4wq+kFHipzr2bMQdmJvsyvb4NKo3R6k6kcb5mFBe662XPKFpOS+hKlL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797204274;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Mj2pN8/PFPSWL155JiOeLUpPWogyDr3g323wkyEplYo=;
	b=APAZBKS+R9BA6x80Bb9pVJHMdGmvuh2PO4lJXn0/bU0sOOhpxNRxtgKfJhco0O1DZdBh
	 1tYq+qC3Hwx8DWjh7BGsHy9fL2DrJ6OrA9ZDUgGlmPKR0ooAZNSL86ikPDu+LZv3eGkt9
	 RroRAxMqRuNwyrQmOu2SEkJs/Bq3xApJCXboywDnLh7qX44TlXmwF0c5AD+3PAHbwzqqf
	 bXXMhbeshiL5qr3hCerPIvcuDQrI98Jm+K4L8CuQuIwhmI8dczrbpQMA2knuNNO2bML49
	 rtCF2OxusI8MbHucTWrcynkpoFG9fNq9c95FTpz5DREbkkdEDvsQNGZySHzBj93unVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdGppu4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D393606A327
	for <linux-hwmon@vger.kernel.org>; Sun, 13 Dec 2026 23:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LdGppu4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FBD51F01565;
	Sun, 13 Dec 2026 23:24:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797204274;
	bh=Mj2pN8/PFPSWL155JiOeLUpPWogyDr3g323wkyEplYo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LdGppu4QPxqib/XlI1zCZYfjIRzYsa9kqbkyemC1K0vcv4xayFyrAxmfJJMHFUdMr
	 osNr8Om0qz/PwnPORudfOQmTWpDn0jz3UM0UVY8Jf2FcDc2X3McOtXYmC8AL24XbLJ
	 thitGyrT5HSQHpbAYb5hD2trJzUBMzdgf2/5egPQldW0AlwGzWukVz3IW1o00i3kzJ
	 hVrI+soRJasJgBkxG3diVhfhuJalxu7r+/imZ2bqlyAJCMF/cmyd1XCqatTUY56nWK
	 K4RgiQY05qT5DIHXm83OatuJzMaAPgoR4i2RZ+KBPEGKh9QM+3PF+HiCw0EKzuyalA
	 40EDabWmdrVEg==
Message-ID: <sashiko-outbox-267440@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/4] hwmon: Serialize HID PM callbacks against
 probe/remove
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guenter Roeck" <linux@roeck-us.net>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261213231049.672514-1-linux@roeck-us.net>
References: <20261213231049.672514-1-linux@roeck-us.net>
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
Date: Sun, 13 Dec 2026 23:24:33 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 3 and 4: no issues found.
- Patch 1 ("hwmon: (arctic_fan_controller) Serialize reset_resum..."): 2
  potential issues (2 Medium)
- Patch 2 ("hwmon: (corsair-psu) Serialize resume against probe,..."): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213231049.6725=
14-1-linux@roeck-us.net
