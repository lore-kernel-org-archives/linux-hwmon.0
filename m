Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349606;
	b=vsyG0EaVyxSI/wwFJlyudzrNs507QSu+0XKuXaODk6L2VPMhN8RAqMEba53Jas1ao1e6
	 k2ajfn4JV0kiOqb+ACYCwtt2rwyNKPVrWDigK/6kWBxFjznuEPQvZi011Er2Vn0u9kuud
	 o1yC0HyTKOFNbsLbZnNHJhKDiIDc4qG2FrcSrz8E5WbU1ahpNsvhhiEYjzzQoU0WgofWE
	 MBnuGyIkwyjthGcNozKePrykeoCplVDpo+nxO0yTJGil2dPmUT+rkH175ua8v/bsuBuJg
	 4eySPr2bLWhbxMrUnLo+rYTvPqxuM27Xl8xLdNw6th359a6chERS2cQSY6ayQ15R/9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349606;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+ADGKP49rnm1chOxj33/Y70sMxG9bnZ7ncx+GM2pbDo=;
	b=Oh+7q/ps3zbibSF4swBoqhTCsdW7uPP0ziMMzh5R7mVXmgQb7unXiNjWoDEp1n+GEN47
	 ZdINqbF82urbHXOVrY2k3vWfdmxxAN5fbBZ/ovRmhBxaL6gu0VzKR3EMH3+gdpJG5fDdH
	 mpo8r8bfeHW/mfX2GiVHBp5pHvU2ZDeJTlgrjabo/dZ5u5G+sHZga8A0ITccZuqwFfWru
	 fYzT9G38Yrr0CN7JRYfC+h2T3rq759HlI4coZGFSGukrHrfQCCoSKqWmCHhlmNu1sGZVJ
	 +0p1AMx0+t083UR941Aa8Rdpu3jMO1QirtRzfnxnVhN02sMiKetGur729OlQoGa0qAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjNFJELi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B23606A322
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 02:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjNFJELi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3049B1F000C2;
	Fri,  4 Dec 2026 02:00:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796349606;
	bh=+ADGKP49rnm1chOxj33/Y70sMxG9bnZ7ncx+GM2pbDo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BjNFJELiWZvI3t6aYPlUu+kVhdVxCH1yojL/0qOVvbuDhiJM+WGv7reoyACnBLIg9
	 wqiY1OrTtz7otCE9hCjSE/DuEUfxJzvJaGg8PbQXQh9eT10jI494Ny0hOUMJkA6wxz
	 Q1dzrSrhTANbRnsl9oaCuf2J2Y2mC87ryi3SXucZM/axLlE3jaaaOgVpO5aguykK32
	 WZDC6QHrWj6B3ZkWRvQuLHeqgtELX9yZeMnZTaQOmYccSQChFgAJAv2B03eb0ZrwGS
	 7IK0ROm2Q3C47R8bNI14ZnGn/pgCpzOth4l9+piBJRTKaPxnsYoJ5zX0IWsENzSaB5
	 R13EKtmYzWerg==
Message-ID: <sashiko-outbox-248930@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (ltq-cputemp) depend on HWMON=y
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <179634928168.74470.5781132422211450535@163.com>
References: <179634928168.74470.5781132422211450535@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 02:00:05 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> The XWAY temperature driver is selected by a boolean option under HWMON.
> With HWMON=3Dm the selected built-in object is not included by that
> directory descent.
>=20
> Require HWMON=3Dy for this platform driver. This avoids advertising an
> unbuilt sensor; it does not implement a loadable XWAY sensor.
>=20
> The issue was found by our static-analysis tool and manually reviewed.
>=20
> Fixes: 7074d0a92758 ("hwmon: (ltq-cputemp) add cpu temp sensor driver")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179634928168.74470.=
5781132422211450535@163.com?part=3D1
