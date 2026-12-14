Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260078;
	b=WtksGUeKUtEM/whiLgmtcpfm32fPW7LCiCHBRgXBPi34BzhHDBXU6Gql9SQ2m2GbGrRq
	 9QnfC+871IUcsyxAle5aUst/A/IxC8zhmsvQLOQKgKaUXCzJKr0f/Wf17j/RoCu1HQSx6
	 N+BNCuBX8eVQnUmRH0opYDzKE6SxnbNEdTA1QhMRExJxPkpHAemVWb0VYJux+W5xbGfNE
	 tH3GFj/L22oQL8rSGmwbWmddLg+INOjJFhYJLYaE5XWGd48dLDSeDpx4X/rtxjrDgYBkw
	 M+3AwYoQc8QWyxCgfpGLFHDRuegrkSRNOIkJIgiSjbSVvHyTuzzXOkPiZyz31N2Jtfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260078;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dbyfGQ5Xb+wi6MOIq9hUYkSAc44z2U3KFULJstgWjVg=;
	b=4zYLGvZjk4G+S0adPIN/LUAmB6Z19hJke/6jJHcky+ZL8m3LX9UbJVbbacIEOmerqFxd
	 L9BWdwDypEzLEyuWJ7Vl2hsZsLobn5X4NAKwS0Cx0cL2ha7adh0VtlfP2f8WfwYcCYnkh
	 k07aSotIi4xkXveQoLffgYavr9Jx/qutzF9F5JERS5dy6+YaDGKv0vAgIAEatbGIsgvvP
	 cYT0+aJQcpuQFISwdN+CkK3vJ4SlyfGxUU152WQLflCc9bzO10/GvRboryogwoOgpTMXd
	 OTsyr8voZzmMBaHawHCHHRvS5SuBxNh2a7hovQqmRgoAcBtuTX6uzNxavDuD728Efew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Rzwxty/1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D91F60A2606
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 14:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rzwxty/1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0209E1F00936;
	Mon, 14 Dec 2026 14:54:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797260078;
	bh=dbyfGQ5Xb+wi6MOIq9hUYkSAc44z2U3KFULJstgWjVg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rzwxty/1klvTe/8V3AnTGuTPP9jdtgvpgJTLKehIQ8W21ShGtjfUF++muo1hIkZYg
	 MtDaZQ9fDhSqDX+csURWJT9+HNpAEPH0DPtLQbOtupQDxqvw3nLOlQZCUj5USAuE6Z
	 p72ws39xvp4Jwcly3MmNrCyVEPkV8QD6lfRfv8DqOjQbihdzH1M3U2J3Z15Xb/r0Fk
	 7NR1uUdWg7sFIGYcMfYgGSeKv1X77Gzue+xKPyQhh8yuQFK2/fLm+XLlkvEzmJHYRh
	 4gB25G/vDS/QFUeOWt+8DbJOLd3SuuJ+myatP0+fNnSMBb103DDMQwt5IKDXlmn3gq
	 CLTd76thOuyVQ==
Message-ID: <sashiko-outbox-268783@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 00/10] LM5066Hx hotswap controller support
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?SnVsaWVuIFBhbmlzIChUSSk=?= <jpanis@baylibre.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
References: <20261214-lm5066h-support-v1-0-d8d49ec150d3@baylibre.com>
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
Date: Mon, 14 Dec 2026 14:54:37 +0000

Sashiko has finished reviewing this 10-patch series:

- Patches 1, 4, 6, and 8: no issues found.
- Patch 2 ("hwmon: (pmbus/lm25066) Do not scale telemetry with a..."): 2
  potential issues (2 Low)
- Patch 3 ("hwmon: (pmbus/lm25066) Fix VAUX to VIN telemetry con..."): 1
  potential issue (1 Medium)
- Patch 5 ("dt-bindings: hwmon: ti,lm25066: Add LM5066H1 and LM5..."): 1
  potential issue (1 Low)
- Patch 7 ("hwmon: (pmbus/lm25066) Add support for LM5066H1 and..."): 5
  potential issues (3 Medium, 2 Low)
- Patch 9 ("hwmon: (pmbus/lm25066) Export LM5066Hx config and ac..."): 2
  potential issues (2 Medium)
- Patch 10 ("docs: hwmon: lm25066: Document the LM5066H1 and LM50..."):
  1 potential issue (1 Low)

Detailed reviews have been sent as separate replies to patches 2, 3, 5,
7, 9, and 10.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-lm5066h-su=
pport-v1-0-d8d49ec150d3@baylibre.com
