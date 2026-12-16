Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458727;
	b=BGcnz/czOH7spCZO0p+s8CKt79yp926L95WnlMcObj1lnI8y2wOzacBBXs82IY+QtcFR
	 81U8kpVpY18UqRJYeAPZhPzLpnLBwO5mzE0Esz/NM/5eidnIZzbExl9SnHX/XJhoNkzqJ
	 /XFLqtDDaa3wtQ2SWv/f7Rfv28MgPd1+yD5hPN/zu3lN+RXhSdX3rTMfIGWhNhMpEgcuZ
	 EvaZhtLnnbECiWaKpLsEQP1wXJlJDPrqh/SjCk41aYTM54iQ3OluH36lrLXRAnRPHfarJ
	 ZjzQUa30zTKDOGWruRxBEJDtgLKsTeJSQP7aBR+3wVYbYAaofJc5fDxvhx1GhckbmLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gcSCIq/P55mw/jDNcCbRPfwo2Xbq0/x/f7gfFrRoQp0=;
	b=EzAmQxQJX4thxpytUYaiAnpt3jg8+dG9R/fbV20wGIKVLExDOrHpdEY+TXBJNncoRKVM
	 dkhj/v36gtNK4W5E6qa/28W7DAQc+2j1SgEg7MeyxoPwuRZs3Cn5dtoqeEwhFGAN+AUYw
	 2X1crZV7Brh3EbHluFSTBtFXdC2OyvPvFyLU+FVN1f7KBmnE+pG1G/7wFAlQgEkT+lDNb
	 wUmy57c06BZNMVVO2dgaN7XGqbDbGMnPQkd07wfLSTH1TSIn+MbDq1D4pLSraRMwg/Jkv
	 GOYkwGl1g8NstI0ScMG3pkKZeMnqgG2XJOGZoDBYDqTb85W+0cX0CoeUOsSS8UctScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPhai4GC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0938606A32F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 22:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UPhai4GC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C0121F01567;
	Wed, 16 Dec 2026 22:05:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458727;
	bh=gcSCIq/P55mw/jDNcCbRPfwo2Xbq0/x/f7gfFrRoQp0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UPhai4GCKgH/H30pUrzEcYArIZVWRz+L3RMiicydnKZsMZ9OLChlBHJIXlI0hwb2D
	 COmEpKNR4g+yNu/dd9zQWSfHlBTThkMW3D/uByKcr1VMPtHKiuD2phT3WIckTMVdYc
	 reLkk1gF0+b3mdwGMbAqwB1Z34/wDzi1i2Qgwe6t1+YGhvz5FcdpwpyWrVQ9kCICRD
	 MqoaMsJuTPdFadBHRq6qXcs3GSeMyeNLFLr1mU1G8c5RYeKNxNNubEilTWBALD3aMB
	 k5HNHvqdXnaTQY+HGVViuV1w+ApSkUw96/dFIEw9G7I6EzMmmAnj9OIFB04JM3aFZz
	 ylusmkSYkIJRw==
Message-ID: <sashiko-outbox-274083@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] platform: arm64: HP OmniBook 5 16 embedded
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rahul Pon" <theflyingrahul@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261216215233.1962-1-theflyingrahul@gmail.com>
References: <20261216215233.1962-1-theflyingrahul@gmail.com>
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
Date: Wed, 16 Dec 2026 22:05:27 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("platform: arm64: Add HP OmniBook 5 16 embedded contr..."): 6
  potential issues (1 High, 3 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216215233.1962=
-1-theflyingrahul@gmail.com
