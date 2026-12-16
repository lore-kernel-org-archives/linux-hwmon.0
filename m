Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409778;
	b=MeMV1qZjMjrspXOp7zLBOeChKOqqJ5c+QiQfTrlT1yf/OoXMquEyt3+EpoNZMKzx6E8t
	 GA6Pf0/ewbecG1qVRqJtskWBlWtx2dcZEn5ND6Wim6+aauLypbuKDJJ+X50xOIy1h854N
	 MY7mUm3Cz/t1ldu3rcX4Eox1TA/w1rvinEYJ6+TcK+EKwApOUnKJ3h7rx2mIU9mZZQu/W
	 Lfke4gKSiNEMGI20AfxK4LtvnOoMRm4VRwmP4Rqj6fiyLoAkpd0Vuw9RF42U+0jc0R8oV
	 sRGjDi9Syz0IYLq/RQtAkX49VtyKMv2vuHSZUHhGr7vi894qexXIVvSbhxMjAd3SwOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409778;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6EN1eRbV7B8VECr0utui5IC1vcRP9gNpYKNQ5VQApMI=;
	b=dpEQWQucY5g/9e6wTefA/nRNM6Hwz0NkthVlm0oSXVH0+AyLGnZ3b6tyA/CXoU3rGlqh
	 74LAlFVkjv0LHP2acj67oUvMtKEpfWV9u/C7s1CED0FzoSRZJHytV05ziXRO7DrRjfEI0
	 qakLWjCoEy2AtvXUXoi597qn+Tyrcdg5OHW7SyHNI20RwHrTuOjLp6sJJQ9gwQ71Gcz3v
	 ip1kBlV4FEzJDNDWM27jx61A0Rs/gYQEMBoE4Puj6SP7lxmG+LUIoz9ewbVwx8YNCOOlB
	 d4wIrTmHfNG05f7TBNhlJN9LwvPyxIU9GjWH3U2PgpiISGZnHWMhBBuPw2DleZBOz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEKQz+nZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E493606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 08:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iEKQz+nZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 372351F00936;
	Wed, 16 Dec 2026 08:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797409778;
	bh=6EN1eRbV7B8VECr0utui5IC1vcRP9gNpYKNQ5VQApMI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=iEKQz+nZ9ag6l8YmXmnX4/gJLWwFEENqDKEi/FAbuS6XtYEckl9MGArWkBOugQWSP
	 HnzG9rZ67Ry+GqG5NQ/1RbGYOeLYeboJPT+Py8ppV0Jk6KONH5lu9SrUTEZl+xhTf6
	 stZARD9FM18ujJZIf5pCYXyNO9QGi7JY98wAMpHk5VDOHVDJfyCRs8d/rk1N+H9hSM
	 iJq6xS3vA1xEmOvvjZ7peLLt6j47EWRAIViaUI6vc1unj8i6NqOcxOnfJ6QSqrrTwe
	 VeqcqXMR4tDJ/XRW/kM+r34aRfIR6qmM/8a9TdwBNxIAwi+72zxv6MKdX4yRb1nV5V
	 u6NbmLHsp7MaQ==
Message-ID: <sashiko-outbox-272512@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] hwmon: Add NCT6692D support for the ThinkStation
 P3 Tower
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiqi Li" <lijq9@lenovo.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <20261216082059.61796-1-lijq9@lenovo.com>
References: <20261216082059.61796-1-lijq9@lenovo.com>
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
Date: Wed, 16 Dec 2026 08:29:37 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216082059.6179=
6-1-lijq9@lenovo.com
