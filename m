Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575262;
	b=TvltMxM5mOhXWYaEEPLRJFYLp1xEiPWuhErYX3V7K139YPNJXckNbLBQI5nbmAs+yWFp
	 ZYFR+19ddVH6T7aNOOn1cvSoTm6rclMUUTmt4eFllf1f9RmKiJP7df1B4Ov3Zv6iUZCQs
	 S2mh1Mki8gBp7HntAZsLywCdnbwBhmfreNh5oGUIYw/foNJQ/nCVcul/JcGbfMA+SOud/
	 BIRiKZHlw/UejN+YGUsVkpQivR2QX6mDIfORVVUnDua1cVOVzbdVoi06PHSj0x6LOp1ud
	 uWhEPEUeP8ZeSEmB3pTgD1SQwiGky4FAev5IBzF1LU88H3bHebWoVRgxEXckF1eqL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575262;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6wtqiFBYm1RK25scnjojYJk2wHVQ+lNphnbuON5BNAo=;
	b=WoxO8M1N9uuC2rgSW2ACTYchG6jBOqHztn3UIhWIiJcxBC63GyCvE4gaA/sy15GcTDkB
	 jApZcDNLtuQN2UucOZYqh5w8wL/nlHdMdFRDPnvao7XgwUqGy8YF/Ykm3fUlqjRZG41fU
	 sPQdEhX91N0Affq8YEtOKPFrKGrdqGPHLV4mtmsqILcM9L5ZI0G+Ct34+6Rnrplr7ZtZ4
	 m+6N4CshRV5z4nozl63EyLZJPdcdqc9dOXkxggTvbHRSkMOcMPcepB6kvLeNzFz/F/tgy
	 tM70JY9V8hrmC+aNs/zaiwSsVvTHH3/X0r+JQ6TW26S1DJkSyrjYKUF0nqvwrqyd3Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dizrfcq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 354AA606A31D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 06:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dizrfcq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1F71F000D9;
	Fri, 18 Dec 2026 06:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797575261;
	bh=6wtqiFBYm1RK25scnjojYJk2wHVQ+lNphnbuON5BNAo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dizrfcq0bFVdCPd0xCXWf8z5pZ2Kfc37OVZiHoH6GSgAbrz/7Q6W2kpzDPn/W9eL9
	 RrRZ4+qTUMko8naCpzBdfWaXoc1GPuIO/VGT6ic4ayl0QIxeOErxz7SSAJFUbg6FfS
	 DGmIzL2A49Mo7E5hmVl6MPsJYp9lULhVco7SbAdDHZb3Q3M3igzVW4U0ECMUM+wtkZ
	 0bbDEZ+wwJ8T3IO6gdrAtXC2nl3MGogSbHCj10eQ9b8u7k7QhdOg6Gs4pD8EEZnWIf
	 fRYcpQmsQmV2NQeSd2ct36Qi2RIIIYleLUQUYdppZz7bBDt251lvrzQE8nIK7gsqmu
	 DXjyuBB7kuBQg==
Message-ID: <sashiko-outbox-276832@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] fixp-arith, power: supply: Fix linear
 interpolation overflow and VBAT-to-Ri bounds
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Ruijian" <li.richking@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261218062003.2728167-1-li.richking@gmail.com>
References: <20261218062003.2728167-1-li.richking@gmail.com>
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
Date: Fri, 18 Dec 2026 06:27:41 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("fixp-arith: Avoid overflow in fixp_linear_interpolate()"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218062003.2728=
167-1-li.richking@gmail.com
