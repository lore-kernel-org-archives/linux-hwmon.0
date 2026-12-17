Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496061;
	b=bE8pM8NwUlKCy70kTXgd12khnjMI0t+2fIeC84RdNaYr17VoHOJ8dOVwUHM9YzHd5Vah
	 LoQO2LVX6avD5Y14QCw84iEAUfQTd5UKAanTRVfdR8ktOHd4YaiQYuwhkn+0JB6V66nuG
	 Cm/6Y+2QQ5ddeq6rspeCjm5kWHsuyKHmObEc0BTiilbPW+0DjgcH76arRlAWgtK0a8SH3
	 MM61De4m1rzrX16aYOy567sucXKI7QW+oNodHOptqPw4XwgWXzYmiMyA+F2NO+1ZBtZON
	 kF/errRnfm1TAqJBTlECvCzrLeYWvBZxvWCpknMRcWLh4BcydhGALoi+tkC6FSvx3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496061;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BSGwRT3RhMERnrwy0sVZE6IsPN5ZRYIxxu+EPhhj8Qw=;
	b=Kn6ryocBehZOVMnYSapksYtu4FggY74xscA7ZWKl6NyNFxQAfhGn8MykQWfytl43mDrU
	 fjP30trPMewErinOUAj4LoKgtqGFKwjOLFKNzQAnlQ35tor1TZw7VVus3b+yErcSei0pb
	 DgOWo8Lzc9KaXA/5ke3A/T+P7MM2Wu2D8VbA73QnH5dg9fX6pU/Jpguo4nof7nB5S/9Vo
	 2SXaEFU/vJkh+b/ZBN4RXQsA4kDwbQU5cX0ekJPEL8XFA9iAnYtnD4O+XKC9Y59zIZFG+
	 389f0LqheYSDDaxdEymdpr4gzQCBsiwpOneYmc/ml2ZO1KrWBYfzU+TYUzR1Ygr2+Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHUSv6td;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBB0606A682
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 08:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHUSv6td
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59DA01F00936;
	Thu, 17 Dec 2026 08:27:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797496061;
	bh=BSGwRT3RhMERnrwy0sVZE6IsPN5ZRYIxxu+EPhhj8Qw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GHUSv6tdANjPr161Vw5Ok0WMMfyAS59AWNN/eyYPalR4ShI0v6z6RnSYldWBl7BwW
	 zJoXv4azfQXKtJ55Xj4Yg8hIeXEmFfvM7Ki+SKhZmST7o6tFYqnZ7mvMesLqBsEhEq
	 zrBluZjc7/KgEPe7QsLHJkADXWU7VbC6M6jGeewh3jv1mWhDZ1EgM5eKoYdboMBphv
	 UmcJ2eIaCeiuNo2xWiuqthQ0b0dO89q90OcZalA/YvmvTMe1QNOoMdx7yI4eqG7LaR
	 m1XbGDv/8ZZNzCvrDKK/OZQRKRbIEbeDkpDn4fbEltSODFgcwrdqjk0t3iBRA4dWQ3
	 ysLayQyGdMlsQ==
Message-ID: <sashiko-outbox-274777@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (lm63) Use str_low_high() helper
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manas Lad" <manas.lad.kernel@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261217082049.65197-1-manas.lad.kernel@gmail.com>
References: <20261217082049.65197-1-manas.lad.kernel@gmail.com>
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
Date: Thu, 17 Dec 2026 08:27:40 +0000

> Replace the open-coded ternary expression returning
> "low" or "high" with the standard str_low_high()
> helper from <linux/string_choices.h> for
> consistency and readability.
>=20
> No funtional change intended.
>=20
> Signed-off-by: Manas Lad <manas.lad.kernel@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217082049.6519=
7-1-manas.lad.kernel@gmail.com?part=3D1
