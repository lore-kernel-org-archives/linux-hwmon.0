Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209942;
	b=E+kdUMoqvVt/OIpCYou3XzfF5DbcozHS+8ESnzXnlZR5+i08EZ16vl37fsUBbNlUCJnq
	 49EL9Sur0UsWIz1oS8dvT0sV0UiqybBThjotZ9yeMJBuqwhYFAdzrkXtgMEDRLooG3Krk
	 7Ju62dr8kt2CorNt++I6OJwgOSv1E7AVN9e45YdXZ43pOuAppUfhCK9OGrZcdQdx14Ufu
	 3VGG2fCriW7ku6+r2b9s6F8OweV9aQETw20FXhcVNw4IpwC6mOBd6Smbnb77/HbXYUkd4
	 00G/PQu6m5N1Z7wtZC8k8+TP1h1qpdMnNxpjfCz8MrwyqGDmzzjVVoK7RR1v+z3EO8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RyJlA/iUB8XnR+XSbc3Q0aAzOjjGIj1xJI4FbyjA4q0=;
	b=LscLvExTy8Ge8TogIg6QR+EUGevck8Tr3qXMkJh0po2VQKU0L1a2HAtbj7DYY97+oZ77
	 u37j0O53PZKcvkeLXl/wU/0oNd99IhRjObE6UTFM/ZDZ1SOIJMWhpjicuWlKjgu7fJCCf
	 Sywmac6fHQlCps+YLNNY615nTSSdPoNsHkYm3lbr9G8DfbK+uXhUOM2w5iZkocPQlVfEx
	 Wqx90unbA0nW6tpPuyty1rkNA6QfGWc4tYulcLGU7eLlZPUZHA2gQKIu2EbUJGTRZVSGm
	 k4oYr29jr92TEMzvbSRL7bx1zcL3KfM6x6XIWlxvF5++qqSjwgU6hX0u3HqD2TSLPVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdTmtAJB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 591D6606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 00:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdTmtAJB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 134371F01564;
	Mon, 14 Dec 2026 00:59:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797209942;
	bh=RyJlA/iUB8XnR+XSbc3Q0aAzOjjGIj1xJI4FbyjA4q0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TdTmtAJBqaoMVEtrUU42ALotNzJiAfVciWygpncjuWw34apzUV9z2AUrls1bYNNg4
	 W3W3KXMLTpxwrXnwgHVLvF70FV+UpSgf8CYSawDUDp07QzhF1L9nUKifMH5KdU2XBg
	 g6t+DGrPz1WSYFX4kQ05nqh9cC96W3VmlnN5v/wnCZi+XciHo7n+lbNko9XMRYZIe7
	 h85juS9JbnMvJReEXhcpK863s6uDgSwfcwUTjSsTQWD9JciJ+UT0O+Aq0fKD+kusDT
	 7SA1T3/6h86jaYF2NlXn/cQIwR0QHNyJUWKyAhlwn/svBdsyv2CT3Dk2gurdWY85p7
	 F80RlUaQqNyAg==
Message-ID: <sashiko-outbox-267551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/7] hwmon: use pm_ptr(), pm_sleep_ptr(), and
 DEFINE_SIMPLE_DEV_PM_OPS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Victor Chernyakin" <chernyakin.victor.j@outlook.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
References: <SN1PR12MB2528AE7ADF2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 00:59:01 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 1, 3-5, and 7: no issues found.
- Patch 2 ("hwmon: jc42: use pm_sleep_ptr() and DEFINE_SIMPLE_DE..."): 1
  potential issue (1 Low)
- Patch 6 ("hwmon: w83627hf: use pm_sleep_ptr() and DEFINE_SIMPL..."): 1
  potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2 and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/SN1PR12MB2528AE7ADF=
2DF0F438CBE64BA5502@SN1PR12MB2528.namprd12.prod.outlook.com
