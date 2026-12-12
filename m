Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797078631;
	b=A3xCn9Yjvamrsh5CYIEtXRNN4spF6N3h5mTwmS+Cpd82RO2pSY0+W0MpvfClZOUF6fXG
	 fqrrlGsWWfYxQ3bYqjsO4LOY1MgA/oAh9udxWWihjCBSP8KoGRvxZ7wPlhfbbHuiuMYxq
	 njypANF0OmCuM2ZR+bC+PtS9ha5oNVlZUo6tJryIzI3siD0+I8v+wTZ1gcWjjwXkmCH3T
	 QT97jDyWpPnTXt7+fklVNzjEcv9glvb1J5s72CE2nlcPd84dvalGeGXkKqtSgvWY4HX9i
	 nRHckY8rmPdtM4IRzbyoHJkdnIqfBXauypPJn2aElx62OWwPNENA46GJnvM4/D4ahWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797078631;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yQ8fwYqo8Mj0Ru5F6sTcEhjgKNKhNvs3+iiHwPs2gxU=;
	b=oRDdndrczPVFuK2eWO/iT176n+Ou+OIiQZysd1UNN7YjzCycQS2/gslQTvLBDd1FTaY/
	 mlreNCUgh67nOiacKmdDsPO+bAyN53wZTJVDgAME5/NZB6TwVlXNFz/yiOLhiacELgZmg
	 YOOUoX/0gDlM58w/xht0C/gMMm5a+R1OZHkNzwxIuZLG9uRve2ZP0SvU7tWCgrAH8VkjJ
	 6FYHGQvYciASbgN2cS8czw3yfLtq8B05N7r8w2COZv4MZtkjbtOxqThoVbBXB/i7JS1w1
	 w+v1SaX6XJnz18u062sQCLHSj4UIiykK2gkSRl3Zu1Q9OVRm9sMHYIlrHCjKgFwYTbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBf43hTF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3FF3606A31D
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 12:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBf43hTF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2461F00936;
	Sat, 12 Dec 2026 12:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797078631;
	bh=yQ8fwYqo8Mj0Ru5F6sTcEhjgKNKhNvs3+iiHwPs2gxU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oBf43hTF7fuaevTlc1Fh9iAm30Vohfw/5pV2lmPGLnuQYWyEr26OgRu7b01foFPtM
	 W6/Qayu+uqCDGjFEchXjngVLZI86UCaIG7Gs9ETmlhWWRSTmnxLyTQVAtat1tTRv6X
	 cbJL+aXy2frOW2GPDfFbueQrKI7lRWShkaEGnRysK9xwSxTeb9MNcMqp20WsLixNf9
	 ywbxF21qCVj0KJxQBDz1RBy7tnS4dN0PpQpJoyxljthFgD9DxuMttBqjmIsBEKwfgS
	 YvleGdiKQQCYJ3ODHYm17ViHSyq2r+ghtfXZhjHFXKTnxN0kJpTB/yRRs0Vq9Fqe0b
	 qWrPVC2Cc/yMQ==
Message-ID: <sashiko-outbox-265534@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] net: atlantic: unregister hwmon before freeing
 netdev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lingfei Cheng" <chenglingfei@foxmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <tencent_18F034C5E1FCA843BE81B5E944881A60AF0A@qq.com>
References: <tencent_18F034C5E1FCA843BE81B5E944881A60AF0A@qq.com>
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
Date: Sat, 12 Dec 2026 12:30:31 +0000

> aq_pci_remove() frees aq_hw and the netdev containing aq_nic. However,
> devres unregisters the hwmon device only after aq_pci_remove() returns.
> A concurrent read of a temperature attribute in sysfs can therefore
> access freed memory.
>=20
> Static analysis identified this lifetime mismatch. The QEMU test on
> Linux 7.4-rc6 (292ac9b693fa) used a hardware stub and a kretprobe that
> delayed devres cleanup by three seconds. KASAN reported the same
> use-after-free in all three runs with the unmodified Atlantic driver.
>=20
>   BUG: KASAN: slab-use-after-free in aq_hw_read_reg+0x31/0x180 [atlantic]
>   Read of size 8 at addr ffff88801125a018 by task cat/102
>   Call Trace:
>    [...]
>    aq_hw_read_reg+0x31/0x180 [atlantic]
> [ ... ]
> returned ENOENT and KASAN reported no errors.
>=20
> Fixes: 4c0131539fc0 ("net: aquantia: implement hwmon api for chip tempera=
ture")
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_18F034C5E1F=
CA843BE81B5E944881A60AF0A@qq.com?part=3D1
