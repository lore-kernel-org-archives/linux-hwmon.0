Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544752;
	b=4Xp+qOPufHrBebZ0702yPTOXlYcg8CMk4ZkjfE0nDgu76okqSLWrW5Zkt7+oWtQu1QMp
	 LgNd8G1y61NbPhqECRlspQ5VMHzgLMt8XEVgqDCwzpguRKk+NDub/MwEpm5RNqUWR/V6t
	 6BNimFND1/QwuVxgfupFmam+SAQzR65yCUFW9Qo47COiBJAMcKgVY8V5rHkmTzqZqhKs2
	 BmYhCYJOU0pRnUf7ldVtM8sAez4TjgxPwSPy6X+bJBMsGqon7dWNZVIuBmTEEhziSG5YR
	 uj661vBqBnHb1LC6057Fgn9ZtrUO0411gMaGBdDkDoZ/MVx5e0Hb6f8ihUtHcXF+BjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544752;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AwRxRLhdS7bV4Su78EB2YfSXxLQSoHs2oTgmHN8CxHc=;
	b=ss66wLkE9zRDIbuUEGWYUORz8BjzNfDzfcvqSP+cnHiXQuBJdIaGRkxk4k4JXAorsvHN
	 H4wLIMjtxRlVN1QhA8EA5YrIhYn7PYKfr1vgIGwSG/AGxl0M23v3urPK1BQbdFlORhc79
	 Jjcf/7zMgqoChWNTEAaLBoOVy/c53zE/A85e9RrvlCwCXd1T6IBBgcjh+pbZ+2MnngZx2
	 xgPOoLxMUNIP+4fvROviSaQhSgbOCvalPOTTaNuKIJ93HFtX0/OAAEYcRmCcXPNlxcM0g
	 TkI+XFM2HIOSwfIfhTNbzWDSk2xCDVfoE3t2XCJZao+K5Y/8Fx94FZJTYAE8QF5nrSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpCEKZYK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E49606A31F
	for <linux-hwmon@vger.kernel.org>; Tue, 29 Dec 2026 11:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gpCEKZYK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769161F000D9;
	Tue, 29 Dec 2026 11:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798544752;
	bh=AwRxRLhdS7bV4Su78EB2YfSXxLQSoHs2oTgmHN8CxHc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gpCEKZYKr4DAhydO714s9koCbqE8Wm7rF9O722IxfYj7Bfseddq/ktP+U+epLpgNG
	 32lPtPCO5+SrFKR0jFOCRMjatUPiOe8lVJyS+XXCt9r4LxZ9PNhGhyHuuNZ4CgRNU4
	 Cme8QR7dBLbcDpa0ku25bGDafUSwRr06WuqVAhcZyP9NrMFPT0x+u0ccRKeZIDfjk2
	 Q6TmEo2R9ZdavTBcw0aQH8R1X4dPrTcljmlMQcV6dF9S16gqa98YkElrxW2nTIBLm2
	 9LNI6nfdSY6ZaKn5PBSVFyrjpbGeVko3q+/GgzodSXhjRKg9+7rPono6otCY7L4tVB
	 NuE6cHTri0CdQ==
Message-ID: <sashiko-outbox-291444@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] hwmon: (ultra45_env): set drvdata before publishing
 attributes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261229113956.943697-1-shawnq1@163.com>
References: <20261229113956.943697-1-shawnq1@163.com>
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
Date: Tue, 29 Dec 2026 11:45:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] hwmon: missing Signed-off-by trailer in commit message
--

commit c27bde72234781b1792e79e4a2538710af02c4bd
Author: Shawn Shao <shawnq1@163.com>

> hwmon: (ultra45_env): set drvdata before publishing attributes
>
> env_probe() creates the sensor group before setting platform driver data.
> The group is usable as soon as sysfs_create_group() publishes it, and the
> sensor callbacks dereference the result of dev_get_drvdata(). A read in
> that interval therefore Oopses on NULL.
>
> Set driver data before publishing the group and clear it on the probe err=
or
> paths before unmapping the registers.
>
> Fixes: e04180882faf ("hwmon: Add Ultra45 workstation hwmon driver.")

[Severity: High]
This commit is missing a Signed-off-by trailer, which is required to certify
the Developer Certificate of Origin before the patch can be merged:

  Signed-off-by: Shawn Shao <shawnq1@163.com>

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229113956.9436=
97-1-shawnq1@163.com?part=3D1
