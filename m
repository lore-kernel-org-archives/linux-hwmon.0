Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796269562;
	b=k6BtXUtq+heA5cNPyfrRmSJecO+7u+NESpHw24aiV7lj7ePilWvx0WL50kNIkZcumMPO
	 PXDd0WsSnoga5JoHSb+Kg9PrrikJHG1lXVl+diiUS/LK+PnVA3Ey8VSUz9wV8sH1wpCKl
	 tEyPLWs3SVe+qiMRnPLiYkk4jT6pGDa0vb+XxixIY6EPlspRwwdfNViKqUwg8ZvNS+ERd
	 6rgWt807kvvrHLVWinu7oDA5FCSLIk9GLVkWr4FAXs53bbwsXh2/c7+QSL0PpX62WZLeI
	 O5FcE6qkQ7RMO4S+IX7YX/c/Wt7Wlr5ybYBcD9jd5dwzvYJNE7xXbw+tsTfKaVTRaDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269562;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=VDnr7SPSD6wuYpY+hQmMPqpfquIJ1X+sObr//8rZ8Ds=;
	b=VQT3cQlWyozS5yl3hAAEHg4BHEKBIApzKpL/dIlTX3LfgoWxmmYgI8zMrfK1VdnxaZ4n
	 bGgeUXE8YbZwKPHku1B1fUBZZEOhVQHzVEOrbs07UG0JpTYHAg/W7ACDK0LYiZxajTw9H
	 L9tysC1kPpMzPhYpGMtvJl3K409v8jfV+hFLiuz82vu9wfBv2JX9ruFEcaGcXRjBjCKCr
	 VClCcn4bh3cmssDqIorND2Fqt8xZuLajIh0FdVPsljj8uSnp99MeeNY1khQ27eRCzFYdq
	 uRMmjMvwaOXdeohZC1GD1/cl5pufL3Gly+GXbHJSkY8pHAjmNXxl47QIWVOAc9AcvoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+8C3XxC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3577606A322
	for <linux-hwmon@vger.kernel.org>; Thu,  3 Dec 2026 03:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f+8C3XxC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9C91F00893;
	Thu,  3 Dec 2026 03:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796269562;
	bh=VDnr7SPSD6wuYpY+hQmMPqpfquIJ1X+sObr//8rZ8Ds=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f+8C3XxCISUD4TTE2x5G8LaZQaComPIxmfkVXcM0296CbQLPXB0DmaL39aEHgJDeI
	 8A5P9q+okmUvbyWB8UtM6Or6fl4VK2jVbpEm3f1/kvAuW1jIHOiaR1dH/py3bDYk7s
	 CD35Vb0HDQWviB2fAeu7D/itzTQVaweX/SG6naqSXln0BRm0n2XoITwG5G4D5mLB3/
	 K08yIa0zgxVXRhz62hRVqxxCAad/TAZyExmY8KtD3myb73VYD0Mh3Wmu9v1Ns7aCon
	 A/0K3CjeP//2829HMJofAq5K53pSbiQj6ruyu9JkO9L8GWG2Wy+9HeMf+l2fIcMdW2
	 y2yR9AjuDZ8TA==
Message-ID: <sashiko-outbox-247109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (xdp710) export the OF module alias
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pengpeng Hou" <hppiscas@163.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261203034406.62675-1-hppiscas@163.com>
References: <20261203034406.62675-1-hppiscas@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 03:46:02 +0000
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list

> xdp710 exports its I2C ID table but not its OF match table. Export the
> latter so the OF modalias generated for a device tree client can load
> the driver.
>=20
> Fixes: 35fe06d94e39 ("hwmon: (pmbus) Add support for Infineon XDP710")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203034406.6267=
5-1-hppiscas@163.com?part=3D1
