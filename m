Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647051;
	b=URxVISH0Hcxn4pNCkwassmWd2qpHGlTrBG38Ju7gEE/XTm39Yo6724MnoLxAdB6Uq6wR
	 j34vyP0jK55wqMfueqmu6PRKnW2ln5t0N+abu0fggSnsFR20liwWktE2G7vkBejRGs67n
	 zI4u4p5HI/O7Zhv57NH9THtUC2ICtFEgJ5vLSnLwlVvDPR9zPax5+i9qA6W3ZwiRF/lJE
	 3sV+PCgeuhYL/Jwd8x/WBwlojyCMD3ER49Mh2PwGz9caGOqRrOz3coSVBtCKNv2wAgOwa
	 Y0T8TWEb6j7Aa8hA59YSKXr4la1K+xMAfvYVNAJwlRvpilgsjcxgR1MjUsVyTlIqYdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UROKY3xGZGbHY1lXpbbLwf3JZWRc56dI/yMY6/66rnA=;
	b=I8bJxVZy8Num6gvheXDnZtzDAXe9m6NKvrZ72WkKBEeVFsRTuoUu8ig5pBoZHQi9OyHG
	 k/WEzK20sMPy8m4f86ejrqnVW39VVP2wNxKfEnyjaOfAeELjYAOX/9lwEJdjCyQ8HIdHe
	 3asC6TdvuSPlhvY9yCtRnLBa4HgICga+EzH8ttSvmuY7p8XfjE9HnLBE5vWah/C5B4B6X
	 ZCxCf2ploFIIt7b6ZowjuJMNTVqA8+u9HMdxlzbeoxwY1LJ53cXjU9zBeR8d8SuthXwvC
	 ytGVpMKElI/srBsgsEfSCakgdBqs9c4dT56G03E3+71ZJsa1Qcsa+Zs/5+vhGWv3Vww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK93jeJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AC71606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 02:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FK93jeJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F251F000D9;
	Sat, 19 Dec 2026 02:24:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797647051;
	bh=UROKY3xGZGbHY1lXpbbLwf3JZWRc56dI/yMY6/66rnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FK93jeJLJ0fJ9GsC/J3OYYM7rvOKPrlSIKyu4In8Rstn+mKiPVJdxJa0CcBrZgrgP
	 pgKvW057K3HtU3E0HsjsGkZhGGy2V10s/szFo88XCi+5TvMsMndZuepwqveFt2WA5N
	 4dHQ8jZOBmw+9mtncrMblPxZhgLvcXmJ1hZrCsdmFHuASChWBchqFWYMmgwBwpt9OV
	 thGkqq2ptea93mrl4wS8ANgOKyxmO3Erq4hd91vhx/iSBXmZBVbTqboMCgK3fp5mAo
	 LokKrZI5h8ecoJZJOIBAIrt7hK5iQSFIbe5RsADfi2TH+PADnnd54bB18xp3aqQ/8j
	 Hzhja1j+t7P1Q==
Message-ID: <sashiko-outbox-278915@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/4] hwmon: (pmbus) Select page 0 before reading
 registers on probe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Korn" <akorn@google.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <cover.1797645133.git.akorn@google.com>
References: <cover.1797645133.git.akorn@google.com>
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
Date: Sat, 19 Dec 2026 02:24:07 +0000

Sashiko has finished reviewing this 4-patch series:

- Patches 1, 3, and 4: no issues found.
- Patch 2 ("hwmon: (fsp-3y) Mark pages as virtual"): 1 potential issue
  (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797645133.gi=
t.akorn@google.com
