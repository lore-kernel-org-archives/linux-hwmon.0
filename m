Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762357;
	b=h3CuBNuLWQidwuercaGiL4zxpxI7ERJ+35onbbapxr44hKeVa60aneKa2OxjJPfo9RQv
	 eHV/eo0EOkHAKyR3Sfc6Upg2EKYpJOqLuh6qfVWsoVUDZbkk5DPkZ7fiyxRvSlOdhXWCC
	 U7TcZh27sy7kIVAdBm7QXiJmwRE1SN1NzDYYAoQ+FS8mX8gHsuKOVQAD+qRRXPZBt6QpN
	 UsBP7LShIYBApEWG145jY/sOQcDuyPiDDm/RRJBM93SxU37gu9G58AdPd23ZblnqqXjSy
	 0zhHF4xUosPcOMt8CdHiTOpQvdrGh+DudeFvuxlf/sdHatWwGqVHvvFisQQwAkjecOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FM4HlDAUp7NhZl838cBtfOwWZWRMtjS5TEYezBdoYwo=;
	b=gZtrXC7gPJejru52uAmQpuZBdH0adkhAQCr0+CrRHo7qjbbKzC8dbioalRqqi+aweSyI
	 7p7vvxdYazqn2JJ7djyp1krvZB62Ys2KArCFfH2Wf8JmhlJJZRGPHWyJ8ULKrG6AYWa/p
	 75lFvhNPM2GJ72UNw0BLlRkWO4JCuffSwj8MZkEa3EV9Ixt2areR7ftWQdUPIutPoDT3w
	 VFC/1L2OUM8ePUKKctrs5yh3QYurYjdB/KHsobF9cZkliUmQlAKrNatTvfTPzCVAzHXRi
	 E1LcPQ1sOY4qi4MO0nIeU1WKcXeBR51BI6InEiD2F0m6X7TGEiajmFnMc5Xu9jFdH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVG0g9C5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184C2606A31D
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 20:39:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YVG0g9C5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97C8F1F0092B;
	Tue,  8 Dec 2026 20:39:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762356;
	bh=FM4HlDAUp7NhZl838cBtfOwWZWRMtjS5TEYezBdoYwo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YVG0g9C5U04ngP+Y+UjF4QsToX26a4iJfWBYZOP5LO0hInCcYILJpeexHU6tXCDJo
	 wt/tQizFnVMAGWuTvUl0R7YE+31IAHGtv+pKDJKaehWk8vqfj9qIhsaS6KoTiA4t7J
	 y0J/71ZXsGdzkUsITH+gaM9NiZozvrc/Te2vsiNzEWj9WTwfcQIoGVhStHE087D+3I
	 oKCuw80sRzzCGl1j01Xe48Jomr0epWAMwiT2zh2wGlFOvXDLm4trGlDxT+LTXUZN+U
	 7tQOj6TKCMoxsXXdIu99tCykUZvCYKYz1zDM/QCWDv7jcXEzymzNpuLPwMKFxHOpJd
	 qzVX7EbROqcag==
Message-ID: <sashiko-outbox-257441@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND 0/2] hwmon: (scmi) Keep sensors on platforms
 without SENSOR_CONFIG_SET
Reply-To: sashiko-reviews@lists.linux.dev
To: "James Buck" <jbuck2005@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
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
Date: Tue, 08 Dec 2026 20:39:16 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-scmi-cfg-v=
1-0-d5c3308f348d@gmail.com
