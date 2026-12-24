Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083313;
	b=zD0SCTDOfXnuAeV1CtWoXpI7dYUjHSR2XqNWRGfey6jd9sxnviU+0vPKbvXKoZPImeSC
	 /sIfDowBkqYlfIFIfvP2lniXCFpB+GF7/6GxtrGrFTV7c+MQmCfO3xY2ZIWe7atxEPKJv
	 1j3+5iQ0iRPYdrWExWU2ISMEalDtptEto9LXILFFshUi+0WvomhltiJ1cVzL8/iMzzAxJ
	 ggKtijGjihdEaF0Cbkuilk8lj1vcVNnGneWr67mKbiblORK8eVII3lrcqtYb5MlU9sMIj
	 +OTVoJ7C0LaiXoS/v3emxW4McKJROLPA4L71pANVBmaxp9NeOvgoL6FjZNrfp6j9Xqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083313;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SGFGZUHSuUTY62MYnvwNnjlX8g2F8c5whSS97OJQrFU=;
	b=yab4c2wZxg2ymO5ZezCVBfk5wxaoV0WR5o3HvI6hD9c+XjJYVFL4BBMe1rnhBzTkvVXI
	 jyeihlYJhNELoXtl+3kOUsrXLo+ucMdRYZKmCaQymo2NArPBudOUCtRQdd3RtOpVnDqZo
	 bSC0VuTCAE4uF5euDG5vsLsv7/B5z3zZl3U7tAJ6s4Z8ixJoo+2H+yaWsRbuuSWHAzhFg
	 AwO2f9Eb+sYtP+jJ+TAa+IfS5nAeCSJtC74J4kfhXdpNR8UcqGCi2oBNEn6nukIMn3mMQ
	 tAlT0+cxQF0DZ5rHDIiP+0dH4N1PhTz5J4ZDUxa/6/r6Eu2dUQLBnhSM6x561nEZC8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCSEEwZ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1497606A334
	for <linux-hwmon@vger.kernel.org>; Thu, 24 Dec 2026 03:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XCSEEwZ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 175711F000DB;
	Thu, 24 Dec 2026 03:35:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083313;
	bh=SGFGZUHSuUTY62MYnvwNnjlX8g2F8c5whSS97OJQrFU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XCSEEwZ6uFqgBCTRcLm5dadVebvrJ7UdYEVn5mrxYWXxg5eakQQPAtQkNVZqcvijn
	 k5AVdMI986Dfuzq3101CFw76MO9nTpgsJ/RT0Yz3Ofaz19WDaauyVWSr+NG45hVRzM
	 NfDMtyzRuDdFitBsFH16x60jrpQ9RAk7fD2zv/81FsHE6ag8tSbaVTkQYY3lK7VUly
	 qrS//5X1U/3CpwONLGd2mH9Q96oKm400ScOSazVKnQQiflbiMAF/36GauyYkKRKZl5
	 XJKb+KhP+fuoUkdw2IvGlyydVvzhWhCInGZHB75tMwupGsCXB/H0w44TQOC12lYfJr
	 E0QOY4mm5Dcgg==
Message-ID: <sashiko-outbox-286820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] hwmon: Fix mpq8785 issue and add support for MPS
 mpq8746
Reply-To: sashiko-reviews@lists.linux.dev
To: wenswang@yeah.net
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261224032542.1906112-1-wenswang@yeah.net>
References: <20261224032542.1906112-1-wenswang@yeah.net>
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
Date: Thu, 24 Dec 2026 03:35:12 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 2: no issues found.
- Patch 3 ("hwmon: (pmbus/mpq8785) Add support for MPQ8746"): 1
  potential issue (1 Low)

A detailed review has been sent as a separate reply to patch 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224032542.1906=
112-1-wenswang@yeah.net
