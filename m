Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469166;
	b=Mo3jUl434LIhVLDxN8D10LuRdj7j6FBpXyzLcE8fMWPAcmg3QZvePFROviR3wG75Dkh0
	 Bn8uWyT3iyzH0noNtGcIbYEs76XvbIzOhLzOr4IpCKySKfSB40voOv03gNyODjFgfkTgW
	 574yJe/RIt8bTvOXuMRdb6Y3TszC7vujAc5C+7IM2JeomVMrMcBewiVLzU8t8DiKav37z
	 qa4gHWaOIXnJec9iqlPC90g/dx0Oxts+tn/5Bidd+O6VeruTOeXtFk0FJssBm09cIJp8U
	 OPryH0+faGD7aSTZpOCqeEs4w7B4gbygL57/r0wT0c/7mWX4SmqSIiJCJgrbLM3mR/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NQGAa1fLEXlsS0USPL/1Rp++IAK59WiEn720bc6xGzU=;
	b=IZ+n70+pH/Qiy1hgFkMwWoEpBIw9ELB1gyaoUz9Pqd8YgcxJ6e4wqEOfaJBNCw4eH2rW
	 pauHN+Ev7ja+mSlCM6hlTIFE2XaMNY6TmgU7hPLhAqgwhle2mkfZxQ2X2oD+S6Nn5kl87
	 yFb6Bf/czxYPifD3NWy3eNNUEe50MWG31Ey21iu0oBOJHgONZnmVEl9XwXstnxkC+4Ezw
	 itk8iLJ/TxYL6xWyTyxY2B9OkdhouBnZ/+NaB/6nDy24fdZF25Z6WaKj8d3atz/aApFg0
	 QsHEs0xinkwy+rAk1brkMLRqsDV8vHsv7/i6fvfTf6s88cjt1fHdtYP27odty8OY3lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWdQ5gQ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25239606A31F
	for <linux-hwmon@vger.kernel.org>; Mon, 28 Dec 2026 14:46:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PWdQ5gQ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD2F01F000DB;
	Mon, 28 Dec 2026 14:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798469166;
	bh=NQGAa1fLEXlsS0USPL/1Rp++IAK59WiEn720bc6xGzU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PWdQ5gQ24c+/VyFoH9sBA+0PFsoRAJfVxGXFQbSYK0nruHKWUBn56xm6A8eDFSilU
	 gCW26ISrdEq6XbdWyl1CkKGbFtUaHd/C5ymIVBFcYiPkzCJr7dq3LdrBM7mzA4abtf
	 Vw73OFhbR5Cbc5FCiHpqi/JL/ybcwcVdaC9tqn1ZleFL1FfESxHyOcqtCNfapyZjwr
	 6slw4hV2MdhYOXEG1Ga7Ddcno5tQrlhnMM+Lz/jGRt+HgSAYW6ioEl9njVUCjntO/u
	 12wGuQiJEFAgdPOHToN+nMBBVsrl7v/GRXWZwGMXVLcjoZLM5ILkaVqCoHePfsVvvl
	 IsKW+r2iKu2FA==
Message-ID: <sashiko-outbox-290551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] hwmon: (yogafan) Drop nonexistent second fan on
 Yoga 7 16ARP8
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sergio Melas" <sergiomelas@gmail.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261228143813.1546091-1-sergiomelas@gmail.com>
References: <MSG_ID_0> <20261228143813.1546091-1-sergiomelas@gmail.com>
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
Date: Mon, 28 Dec 2026 14:46:05 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 1: no issues found.
- Patch 2 ("hwmon: (yogafan) Add support for additional Lenovo L..."): 2
  potential issues (2 Low)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228143813.1546=
091-1-sergiomelas@gmail.com
