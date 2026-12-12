Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090660;
	b=xlwVFi4LZtAo9Vm8FTfxJbaz6aGDDpdK0wXbMtg+esI1lUsTTcEETbkTHngaTSsv+cuE
	 XUjUTDbehh8E3wqgHLQEp+nFZocoBJismnj5C9jkC52RikrFK2Dkwike2kvQ5C2R95yhU
	 5vaqXbdPw3ctvEo6AjsPiIX5DgDWaJUB0hx8kpTkFpIUqDm2RuCa/jONGfRH3QjxKaX9S
	 Ex4DmqT+ILImZHJ0BcVr1e0uDLhIsFsn4QBSmYKeOM2H45AmbNkUUv+FAdXThTATlwGbZ
	 EMu+zIBx2xOZwPM9NNW4f7z4y1Kh8j/jlqLAlxHm5Pswd//6TyEe8mFx2Tet9G9V2FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090660;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ix+ZPRY5DD1zjcCdj1daYJKbVf1HmeNsW1KGfPvBe/Y=;
	b=Zs9DBzfo9BCJw9cZuNTqNL88mDXD6L1e9LYsZ8qsBixiewhz1mf+jyKCVkIN6Nqk2MoZ
	 H6B/ZAmUoTEuyXGNEsakpTFLxURKqHxZaHWFjzhJycgCCyFUCmRB0KPlpw1LD+z4p2G91
	 6cEflkoTiq7Kw21gIo+pURF6uCFzyS9fNZGrszXuFZ62HmLetYRwAdDrbcdr4dagGhrIj
	 vlRjL7jeKmNZ1D2WGntv6L35N7l2Xi8qdK06mS+4Njqy+qizOYAkyrsXrHKmkyyBw0NWU
	 RJRe60jmPesS1DJIJFFZXi5xlL1RQEvbhcQLzsFpM7PVaBenV2Naw+sXAM0tVwQVFig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/TvXNIU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99256606A31A
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 15:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/TvXNIU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6319D1F01565;
	Sat, 12 Dec 2026 15:51:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090660;
	bh=Ix+ZPRY5DD1zjcCdj1daYJKbVf1HmeNsW1KGfPvBe/Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=N/TvXNIUiaNao6DC7yQnbaz0CDy5/+hgaQMpi5sV+OFC4j+pRmcHqZAjZJBcmW4P4
	 jLi1a/zRpYpbo17SAO4uKmM7L+2FQcL1U6x7zAggbKDUNHTpv080Gc2tuH5lnePc8m
	 3tGW7yi/jiHKnXSXpQ2Y3HjCyFOGfcyz7PjzrMD2kLcr3iuBvQrtAGg/MPeFHYRToL
	 8xfIkodBX1DDX3iDIYeEN8ooVDl5sTGKRvtJO7o3CyC/nmismOKbquOBsT/BF8pzha
	 248U8X41qaHuEKdkxTdiMYCsT8Ba1kUgmt5wjEtcOtiWAIa1Dwsklce2/vrIx9FceV
	 UiJP4Vq3TCodQ==
Message-ID: <sashiko-outbox-265758@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 0/4] platform/x86: huawei-wmi: HONOR MagicBook Pro 16
 (DRA-XX) support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Denis Yakovlev" <denis@mfthesun.ru>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261212152542.309865-1-denis@mfthesun.ru>
References: <20261212080021.182584-1-mfthesun@vivaldi.net>
 <20261212152542.309865-1-denis@mfthesun.ru>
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
Date: Sat, 12 Dec 2026 15:50:59 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("platform/x86: huawei-wmi: add keyboard backlight LED..."): 3
  potential issues (2 Medium, 1 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212152542.3098=
65-1-denis@mfthesun.ru
