Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311226;
	b=ZSz5w0a5pz/L8WvMf8Ke0kSfNaTJXy1WntHyfVM+JBIyIVn+2R0c1D46BME/pDZURy7c
	 dymOxoj95briwZQHXIfI5wuOReF/qzPzF+AaIOlRAlk52myNrQd0u7sPIL0LcSQWpabi5
	 xtIJ7gh3FUYL7c6Adwm8hCZnN2q9alw+khZiQHoc+VR33j73su4abE8UKt+zEUTHWro+n
	 lMyUe2OWj8Kd0exCKFVYy6lvUcXOLTQtw3VYSRJCL3gQsJ9a7Va/1DMOYLmaD6n7IDcrL
	 LWlDk/kw2o/zhRMTEicAkMFwTPoBM5Btxx/LqNZhC/oPazBeEaHe+Jzc/j7lZvciDKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311226;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B3BjLalehm5ylaQw9izwQGW4hp7tTCHDQqAhbwZd2zw=;
	b=VF5faali2mN/4L2a2zcGDsDcPVxvmRgM0Kn2HUt6gs+AYzamdR4m1VIfxSDKxt/Nw8qf
	 hjBfOquendeE9cdzbk+KpkZjH3uSd1kOEBWc5A9McSVaJk2mVUUWJpAnFoObZv9vkd4zp
	 QiYgHnJ6tHI/aFIpJT0U4lWOrGc6XpTpWQeSYUz8ehv5NP1xOWHB6Y/c2pglNuPeKc9DV
	 VqiY1joc0TEvjeX4NB07R7ZopRCMhKq6/yuoq+7IG2jqCGOv4z0JDgzBFe41oTFVT/3P6
	 68Govk9VYl00/dqVlT+ZeO+P5RBTyIgKSPARPRu8U+uG84myvhkZCLEvzwfTMcPSYPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmAJ4siW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AAAB606A31D
	for <linux-hwmon@vger.kernel.org>; Tue, 15 Dec 2026 05:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dmAJ4siW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62D91F00936;
	Tue, 15 Dec 2026 05:07:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797311225;
	bh=B3BjLalehm5ylaQw9izwQGW4hp7tTCHDQqAhbwZd2zw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dmAJ4siW+7DR1OWqEoUCbkwH3l22b7Vq27KqQMCNORnhUxG/vShWhNC82HmDSkrQP
	 74dbznHYo2SQkI67EpM8CpydnyPesuUy6uGwiPUs9QwQMOGyOIX6iB6KhxExKgw7/g
	 udLJ3IjO7nGynXkNaob1Tmi/a6Nm28n4m8+BeKfCl/8eNrAmGM+u4bLyobk0qMfvLo
	 DyrRzEflU5i+dpZUmg5r14aP/3tQMnzhpuE/LRa2w1q0XY3NLbqCWzi9OWCoHJGX+r
	 OdbNrXO7mh5y0rUkwam7hMBKEG4A0cExk21/XyWyxyeyL4CT+c7lv0B6FBCp5L6A2r
	 mp6KecPAdwZ1Q==
Message-ID: <sashiko-outbox-269997@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (dell-smm) Add Dell OptiPlex Micro Plus 7010 to
 fan control whitelist
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paul Granger" <paulgranger60@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261215050258.15083-1-paulgranger60@gmail.com>
References: <20261215050258.15083-1-paulgranger60@gmail.com>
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
Date: Tue, 15 Dec 2026 05:07:05 +0000

> The Dell OptiPlex Micro Plus 7010 needs to be whitelisted for the
> special SMM calls necessary for globally enabling/disabling BIOS fan
> control.
>=20
> Tested on my own Dell OptiPlex Micro Plus 7010 running BIOS version
> 1.39.0, using a locally modified driver that forces the 30a3/31a3
> command pair: "echo 1 > pwm1_enable" followed by "echo 255 > pwm1"
> raised the fan speed from 1791 RPM to 3970 RPM, and
> "echo 2 > pwm1_enable" handed fan control back to the BIOS, which
> then brought the fan speed back down.
>=20
> The 34a3/35a3 command pair was not tested.
>=20
> Signed-off-by: Paul Granger <paulgranger60@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215050258.1508=
3-1-paulgranger60@gmail.com?part=3D1
