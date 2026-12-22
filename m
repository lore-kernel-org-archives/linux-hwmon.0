Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938602;
	b=dcUmw7H1zosSqVr1GEqPNzLsfBficYXo4w/GZIOwYkiNLNCRLpwhem09ELIGa9zNDOeh
	 sF6BE0BkKRyYzVlBqmptboUemaZKW7ahkJiz7id4QjSDZY1CvQ/xrE1Of0MblkMNYZjlW
	 k1XXeC4dRP+yj2QpsX1uhnmnjGe798NBzzzm1hKtccID2xx0ye5WgzTQnAzgoR1shTWb9
	 TfA2KxIGuFMA7DEk5kke3iTuBhLrhrEyAGyNGNjGCMz/WO80n1ta2aI9ILqFK6FLB1G4j
	 fA7wwHDqqqFon0T9IjgUIovIQwbAQoVyRPVaAWIvnLUcgzhGZ9DxoXwnzd/IoT/A51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KfZ6k3EjH9wqT8Y3YRgeIb7zpn/JoQy8gODdTG/bG6Q=;
	b=aIIuufRkjQYxt4/Njrbx7G4z13MZmH884T8ZD+MNo6KKRhWyLEl7mzpL+KGayfgNnOcb
	 RZ8WDp/516pJ1AZm3cfPzV3KGCXHOUuR71mdfC0rTzMghgXxDREJKbOuI09gGSMRqf3ND
	 4HcDY3G92pXYE+ID8G2gOMRY7HpD2Z2R8uN6vZyHZUW9zAINBRJwWNvusEQRuuw6pDzKR
	 eFpxv0TEgC+Fl+tiQiROuFZibFDX6WWL85hZVJyfOUg8avua6yDevC5efHu3u7sh/g+TH
	 80prYEKU1ERceDsnHIUNAjEbxmaGddNKgNsx8jCOaQeO/bzLmKWpJdJHcbJlG+oAXPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTUPUDke;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3BB1606A338
	for <linux-hwmon@vger.kernel.org>; Tue, 22 Dec 2026 11:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gTUPUDke
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEBE61F000D9;
	Tue, 22 Dec 2026 11:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938601;
	bh=KfZ6k3EjH9wqT8Y3YRgeIb7zpn/JoQy8gODdTG/bG6Q=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=gTUPUDkehBjPi6ju2YaiZX7ryOUc6b34o3lz4hFUeLOgmkrQ00ZchQdWVVRGvuwnI
	 6kd14p8Rsf1DDedB2nLjRD2DfycRwawuXYd1v+CVm7hVTlq2MAuyIsE8rCp3i4HPTv
	 VbVYR8Ei0BN2mxFOiYHS5n8LPhgUzF+U5Iof15QdzLUGAcKrvaSWJuRYHjZt3OW0kG
	 QOp9C4jpCaYAI0LKx9bIPsco/bOnWq4D0oq+Fvs9KRsnBfoZsu/pKdzhWOl5pogcBR
	 v/cnCrd0eaUfHpPixtzucESSRrHee3Cz0NbNXzIpkhqOtbjyCQNMeMfBRBssB8rhAY
	 MobIIVF40SAoA==
Message-ID: <sashiko-outbox-284190@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] misc: amd-sbi: add DIMM thermal sensors to sbrmi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Akshay Gupta" <Akshay.Gupta@amd.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261222111012.35092-1-Akshay.Gupta@amd.com>
References: <20261222111012.35092-1-Akshay.Gupta@amd.com>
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
Date: Tue, 22 Dec 2026 11:23:21 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1 and 4: no issues found.
- Patch 2 ("dt-bindings: hwmon: add DIMM thermal sensor properties"): 1
  potential issue (1 Medium)
- Patch 3 ("misc: amd-sbi: add DIMM thermal sensor support"): 2
  potential issues (1 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222111012.3509=
2-1-Akshay.Gupta@amd.com
