Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579264;
	b=XyzYKHyw8KusK6DzwzKC8kiSlULrxqCJINVo7BDG4PKlQy3XQ/XEinowVukyxUXP8sz5
	 GJX1NUqEOky+QZv8kUNSg3Si/SMhg8AbswoeMFhSk6b8IHJnhKTf34D1ZNIyDTehwORy5
	 GDBWybyWpUYJ4Po7xcqcl+rDNvaPMknEymxnMlDgflCVfknGu5V04GzrduN5zrWJC5pL9
	 rEGUalh54ocKSP1WGD0tmcbYA+REnLh5nMOdk9P6LWMsgQ6H23N6C/gAUV4KUSi/tIAKZ
	 oAbb2p0VlWdGXoWfO8uL5Tr38B6e+TpWLGQMYtMY+fhOhc+J5izNd97JuhWXO8g3CnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579264;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YonRVEsdhpT+dXIviHFPm0SFPbdgCCtAn3HetSuIKeo=;
	b=5NzDtoxvaZYhFtJpsc5OFWNQK2tgDYj9L5RMJpAE2UN4ioCzq+Il9EzDpbS5l5S59V/6
	 Tr5bRGYoNzGFnzsPYxif6JE6ayMrpv+HhpzRIhzXAZAlYLb7/5D1oBGmAGRXhdeyhSfSb
	 TwOuv9rylwCBj9yj0hyqP70HjecMy/whpRsNLItFU0SHmI813z+VapTIfYfb8YMp7cagT
	 iIxqsRWD5cPTt0akG3JBey/cXfAu66gr0UGehKW5FuPsNKbOC/ocVTXaHMANFbOyPGGSG
	 kt1sVnytvbl/zW3VFudPUeuoH3vycFwNICLgXBVtJjQfXjp6tXC1wwxgaD2wG1urZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWfXLbvN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4072E606A32D
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 07:34:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aWfXLbvN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD7EB1F000D9;
	Fri, 18 Dec 2026 07:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579263;
	bh=YonRVEsdhpT+dXIviHFPm0SFPbdgCCtAn3HetSuIKeo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aWfXLbvNmcnv/EjdkIBD3YpTKS9nwmAKIo0B6ftHHQ2k3bPIVQbhrkYcsbajUnVLg
	 5xTSlt8YzkhTIrGCLkdBl9x05Q4b8BtnZPgKGss880LOLRnkTxcyE8UMaxb0vAvuXd
	 b6sxNDCmAgmtZIUgW5nKUm3HuzYSF/K7iuahjBCxgG1IpCVTp16YNy9jkjjhefp5Hc
	 o/1T8tBD5JNIWCysPLZbQAPQt1aXyvKjZ2IDl7lx3PMBwSQcTERVdHaoTTIdWGDF38
	 rDKyK2o8zf8lIWzwHpLSD875a1J3kMlCFGwtrWJgqdX3T2NxuUpCNjcnY/qS1cTRzH
	 KfGLFS5eABfBQ==
Message-ID: <sashiko-outbox-276920@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] hwmon: (xgene) fix teardown race in
 xgene_hwmon_remove()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yaohan Li" <shunsheng1218@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261218072311.3168254-1-shunsheng1218@gmail.com>
References: <20261218072311.3168254-1-shunsheng1218@gmail.com>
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
Date: Fri, 18 Dec 2026 07:34:23 +0000

> Commit cb090e64cf25 ("hwmon: (xgene) Fix use after free bug in
> xgene_hwmon_remove due to race condition") added cancel_work_sync() to
> xgene_hwmon_remove(), but async_msg_fifo is still freed before the
> mailbox channel. An RX callback (xgene_hwmon_rx_cb() or
> xgene_hwmon_pcc_rx_cb()) firing before mbox_free_channel() or
> pcc_mbox_free_channel() can push into the freed FIFO and queue
> ctx->workq again right before devres frees ctx.
>=20
> Moving cancel_work_sync() after freeing the channel is not enough on its
> own, since in ACPI PCC mode xgene_hwmon_evt_work() reads
> ctx->pcc_chan->shmem, which pcc_mbox_free_channel() unmaps.
>=20
> Unregister the hwmon device first, use disable_work_sync() to drain
> ctx->workq and block further queueing while the channel and PCC shared
> memory are still valid, then free the mailbox channel, and free
> async_msg_fifo last.
>=20
> Fixes: ed42cfa881e1 ("hwmon: Add xgene hwmon driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218072311.3168=
254-1-shunsheng1218@gmail.com?part=3D1
