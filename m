Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797478000;
	b=FerPJ0E+aRcFbvcTRXmvjs4MB/4h47yNzT1guYCUkefYpV3p15Hxrchlq4MkbllHcEEe
	 aUB0jY2k4ryowjDoYA/zLxH9v8XffSf5nWCDG1ZOvskZ9XSGap+ErZisJPbIfVEeEIe/k
	 g+gvrLuIwKGF26NEGJQ8V0Y74U2bMMcDako2weuT/c0t/5VzHDC7+LYzJXTYYwWN2y7Cv
	 fyGj0ShOGf0TZwuSQgvAQWxktLqbq/yUQvApCj3031SIg6QgvNtxQuT6LxRLja91tmKov
	 a/5alPvij7q42hh19EQnkkAqDyQpjYerYfMJn0LPBrFZdutbRz9As7Z/nYAAMp9RqIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797478000;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oTZKcvJRYG0xSWzpiTeFWzR2TyR0lEgWZMdSO1hoSRY=;
	b=l0drlhc3t91kJhIDMntdhWLoNJjFDObgOWDnKSdvCVE/LMJ5KgUTFu28KU3GrGEZM9nU
	 P+n2H4Tf5OHVLmd2i/JCYxmsNClhcmrhKjSF/TMybL9/My1WBlqZza8reY2Z4ZlScx1SA
	 ge7X9bnd/E3lCWx86RltYf/h1bGJixCde9khuQiYghWfjUB7yYzlxioY5iwHlQSqW83Mx
	 W568IlwHJjKGMwfO55creEt28tvUuomwjAcSylM2OtDW7db2RWpSY7iFlsiO3lZJGJz2G
	 d5xE2vZqk8Z03RFIUvia7tPdorDu9SDpoiwwD8QESguLVZEiiz+6GzsMqngkcaWyA4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5gcGsoX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA347606A31D
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 03:26:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E5gcGsoX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392DA1F00936;
	Thu, 17 Dec 2026 03:26:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797478000;
	bh=oTZKcvJRYG0xSWzpiTeFWzR2TyR0lEgWZMdSO1hoSRY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E5gcGsoX7lMgASxFV8pGXYVxK6JlHVupw7Wq3WUusy4XXhBaq/3H9oSfWTDjyxicp
	 A51Zdt/czZ3OhVmWHb0X6oFAL7NSyoRgXTCLMgR3QdvmGDMXWZlOS6/Jb/IBuGDO0C
	 Huidfg2KSlLR97t+0OviJmEdJUy2Xjez3OowTdMjYt2Brs4M8EsC/W75xqyGJnPkjs
	 2jGwyPRRFJ+MBJFtlDGDhtCtDFITL05UUNyTeqLfxDBSZGYPqDKjU19IEybgEskiJ0
	 jEmugLyHJxcrPPmOw3osw94yW+TSDCMZmltN7CTUPXywLImfiSMuKMYYBFJ4uXSoUO
	 34bZbNp30HsQg==
Message-ID: <sashiko-outbox-274403@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: kfan: don't build up channel list manually
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB2528EB625BDA1167959002E5A55D2@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528EB625BDA1167959002E5A55D2@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Thu, 17 Dec 2026 03:26:39 +0000

> This driver wants to conditionally set HWMON_F_INPUT on its
> fan channel. It currently does this by manually building up
> its channel list, but it's simpler to define a constant channel
> list and conditionally return 0 from hwmon_is_visible.
>=20
> Signed-off-by: Victor Chernyakin <chernyakin.victor.j@outlook.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB2528EB625B=
DA1167959002E5A55D2@SN1PR12MB2528.namprd12.prod.outlook.com?part=3D1
