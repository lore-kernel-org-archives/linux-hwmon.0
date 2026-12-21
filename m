Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892968;
	b=PTVOR8lFeKPf+IkuFGGTedbP1dFvEXFbUIkdjCQU6bp7gpMpA++l41+TJnQt8zvomQh5
	 6xAkUzN2B7YJ/d9bpPVAqcx00qDuE3EL0MPfJKdXGOvVzE4NvwZkz5BgfOkMfiKuFLP0L
	 JYHlsvMwUzQMK1aAc9YCDPT6FTP0CGyiSkUaa9ZetwYzRWH1cajpapx1d4kaZchI4EFnn
	 59fJJn8NhqEse8Zr03IX8KXkpu3uwrMD6S1KXF8QKoxU+Cip6fP6zCiLTmrzdVIc8VODE
	 fwHa1RfGC4cLxocJ0Bz0FeYe8GhbrmfLTKrDvf5IQwlv8z/oaIb87zkLYrp5MP7aVQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892968;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jwP0KyQrvEKvtOIujyt93rbNHOuVPlgBKeX18Xa3T+o=;
	b=V68hhfy1bMjdSn6a4Z2gvQ5uzPu5JQLzWdb7MeAqNz+b+sPWuv7jDSnAvXkkN//UHmiJ
	 qlF5+C+bJ3PVGFwl8KTqpVQDU7XIpJkNJAToFKscKS6kB7qjhQbKBRZivKGXDk7Gfa9ef
	 tjrwChI952hJIEruA1WfEaYZ6UZbScTdfj3nYobU34gw6hoZCk1tZl7TQZOGCCudKt9IM
	 OERa1DOC6gieTQabuTdkTQh0qCmS2Q6fIyPZ2BzdbhSbzdh2EGYnaMdGmBc6WdnmWZXkJ
	 GsdRRXR6bfqK1WPZ1aA1HrLcTFak/leJXNgCqrPCj1tBmTB0PGvjEg0xNIfAja+NhtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7NSY0hl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7EB606A333
	for <linux-hwmon@vger.kernel.org>; Mon, 21 Dec 2026 22:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y7NSY0hl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58D6C1F000DA;
	Mon, 21 Dec 2026 22:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892968;
	bh=jwP0KyQrvEKvtOIujyt93rbNHOuVPlgBKeX18Xa3T+o=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Y7NSY0hlg5dPKRoEW7lPbYQhqq1GJNSr1MVN/ETea079nkpl/Z8DrJcNNt1MV/XW/
	 9N2pqynUfKzOyfo40vVMPCYUW9uMq7LkoZ1zWlQPVdMCErKdkrEitB7cZ+rI/Vo9WJ
	 pq8fN8yXAyKJ7tM8HavzOEuDphOwmoJFSAWmOPeV9fEObJX55FWVn+Xgk3JhkWRMT+
	 4Dua5RS9MQ3/2F8K5g6RWYIy9QuHjlQzkc9sttELAhF7fwglbxa4SWv6R/gYrxg+7J
	 MK64AJY1Bgc4M4GD77uZ66KK/BRuNg56ijJ2UV9UEBWwqlRo1wQ3tM3/f3ER6qsLrV
	 JOMy65yrGHTig==
Message-ID: <sashiko-outbox-283439@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 0/2] Add Bitland EC driver for Lenovo ThinkBook 16p
 Gen 2
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?THVpcyBGZWxpcGUgRG9tw61uZ3VleiBWZWdh?= <ldominguezvega@gmail.com>, linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1797892432.git.ldominguezvega@gmail.com>
References: <cover.1797890969.git.ldominguezvega@gmail.com>
 <cover.1797892432.git.ldominguezvega@gmail.com>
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
Date: Mon, 21 Dec 2026 22:42:46 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797892432.gi=
t.ldominguezvega@gmail.com
