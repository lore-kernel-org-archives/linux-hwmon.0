Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746370;
	b=RjZPyrRezN/+H7SdgpG6rb0agPTbudPqgiWneDnp2zkQnfyQXMmsWqxO+g5kysxN8zBt
	 niyApjoWI7+4KR8nCbqTdndqMYIfbQRJv/b/iLmv5gRJcgXWri4VIpyJfxx06OWomjZWy
	 +FnXihrhtQsHsOebGJ0VrGiriyvwdF5TGBO7Wcwq8wZ2Y+Bbet4DV1FdeQWu8x01wBd/4
	 Jz8Y7DE8V+LnYK75vfkhX7sPik0ebBUjWm9culq+Hi+QJRJkGwg6SBLj68faOCWSD6PEz
	 fSd/sfl8cV9CgaUl1ONvsILiKwJwFCZjfposkOWTBaQ9CertiP4dpsitOVPfoCK6Hyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746370;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=8pmk8vq3/ujLFirONd3z+DyiV/hGFUcfXjScUmdDP+k=;
	b=16KP1LHZlEfUx1DougWSDXMUZZfgu7G2xYDsF1qaQeg0lAyTMJR0vYK6xSiCx4owoPoF
	 JzsV+Alnlam5Y6F/wi0iKa8c7/CUYWYR9hNjf86I2M4v6zFVGfIKjFEg0oClUXzl17DKv
	 fgKqGoIr06JOvF3CLWUMqENmk9BQEUYokrxb0hVm3OJ9GDWMOv8FlOnlNuhhwZ1+WrQ6r
	 Y2zPVXORY2cXBuImKvTbLLearCYSgyPiQeEoCFil3zUm5fw2l8dO1pc4EbPx+m2BOmYVU
	 bRCwhlLn+9m6B0uYyzCnVaNlTcmD2P/kKSFG+CfIpSFMCrZ4WurSn4+PCexUsJuPXQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaURrTNr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B625606A683;
	Thu, 31 Dec 2026 19:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaURrTNr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1813A1F000C4;
	Thu, 31 Dec 2026 19:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798746370;
	bh=8pmk8vq3/ujLFirONd3z+DyiV/hGFUcfXjScUmdDP+k=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=BaURrTNrbcoJ5AZQxCmgadCNuj4zJ2ggCQPHd6Yz2PXZ5KJRybqMQNaAPmc3dZhxU
	 UIEOhv4+XGF/xnUjoHPE52wLqvnJYk8mADTecndIPMoiZiv669moDu+8PrtYIUfULK
	 zXwmD6aDloioyy9wUN2nYMfKQoimAuOxr+a0Ikyx8Bo51aKOAVzBqFbZL0honmqwON
	 u1vJh9R/lSXrve0nzwuIau+13qdfO5ebCJDLAKARwLspDkzuM2TBnNw9t8k1v/PfU9
	 zHvtsFTGM0XfzMzEE3Zjp62B4Eu4plMwubZEaNuWAjSu/7cR3L+j28IVB1Fl0YPe6L
	 9J5AEvrOqjEIA==
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 31 Dec 2026 20:46:06 +0100
Message-Id: <DNZ6DD83R6O6.2EXKPXFY0VH92@kernel.org>
Subject: Re: [PATCH v4 0/2] drm/nouveau: Fix memory leaks in debugfs and
 hwmon init error paths
Cc: "Lyude Paul" <lyude.paul@maintainer.cc>, "Maarten Lankhorst"
 <maarten.lankhorst@linux.intel.com>, "Maxime Ripard" <mripard@kernel.org>,
 "Thomas Zimmermann" <tzimmermann@suse.de>, "David Airlie"
 <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>, "Guenter Roeck"
 <linux@roeck-us.net>, <dri-devel@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>, <linux-hwmon@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
To: "liupeng" <liupeng01@kylinos.cn>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261009115151.13877-1-liupeng01@kylinos.cn>
 <20261231033052.20929-1-liupeng01@kylinos.cn>
In-Reply-To: <20261231033052.20929-1-liupeng01@kylinos.cn>

On Thu Dec 31, 2026 at 4:30 AM CET, liupeng wrote:
> Gentle ping on this series.

I've picked up the first patch, the second one seems unnecessary,
nouveau_drm_device_fini() in nouveau_drm_device_init() should cover cleanup
already.

(I very much dislike that a lot of functions in nouveau do not have a
self-contained cleanup.)

Please make sure to not send new patch versions as reply to previous ones.

Thanks,
Danilo
