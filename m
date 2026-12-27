Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798385539;
	b=pwruphH6jgJSdBnffUIEY6aB0lP3bftNItnVCGBIVkR68K5n225KWBsxzAqOQeN0zJFd
	 9JRY3TndW29ptZ/Pw/tM5cArYQz24+fMX68AIAHQB6oZKap3COq4qdSsysrmhJb2YslGU
	 7YhAIClQGZChLAZy9hkE+fS/aM6EpYQhrxANtCxT1A/vuD2nkOgf93fDLAy77CiY8Ugre
	 +fOnEAFAajbOcd8zM+a5DTxQBWI5V7hru4zXsX1vZ5y816BphWxtD3X2RoL9pLwszAqEm
	 3lVhQM0ULCOHzCHxDhcjENJMU+pSzCkPDXBiPFEwnoFSkt2z6U0mAMvRay8IQ/guZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798385539;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PBEyvWuqMmKn+gN9QUtA5wo3/Muks4bt5dlHjzT8XTU=;
	b=bGFVFmmJDm4SRTF5ZLz6h0+/6rKIKyvWiTusuban2jCO+rdK3YYELicoCIL5Np1Ib0gF
	 dA9R4mbkoOBgpOP2nObFFhzuTUhBh/fKt3RHevyukDUuQ4qVjIOM7Xb+rhwdr8/ZqD8my
	 EErdXyd/YFgLHiFBjcJ5Q1emgFmN3VturTrPg2jupyReZYaRAIte0Otuh3y8i3lOfd+rF
	 Mfy9tWRvp8YKPdht7KpmCue4tJqYR9L5BPDXm0KJyggi9ZSkE4961AGPttFwBa/UK4uXB
	 6qNiCQVY5poT5MSofqXfvpYnNmQeF3SAjT3Y2sy31vMiXAQpjkw6f85wL5VbtDEZyrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/+NN4eK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEAA606A324
	for <linux-hwmon@vger.kernel.org>; Sun, 27 Dec 2026 15:32:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/+NN4eK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A43241F000DA;
	Sun, 27 Dec 2026 15:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798385539;
	bh=PBEyvWuqMmKn+gN9QUtA5wo3/Muks4bt5dlHjzT8XTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h/+NN4eKqyBSjyuWur55QZbWEIBBWjCUm9L8V7+IuLo6cTU2b6o9Om6FnGapnR67S
	 yv0ICK5exzx8K2UKjbYF3Y5deKn6AgB4jmVsyeREuwvzu7gVD/zQV59+an8VwzsTj3
	 fyWIHlGIadi93NjW8qkfOEiLyHeFGvu4ioXTfxQq/OQOw/t16Rc17lS4m7J4DKGmec
	 1giZFlvviIifGJ45XnF586NYNaq2qIbZs6YURZ6UH4WR9XHs3H3I6RJQ4EGv0J3m4F
	 xVVudzICzWRYBmS8ok8FZjTW8ZgDeMk6n/VhIC89Rg4nAVzByfEgEPz6rvr/dP6/67
	 wwMXWCwctqj8g==
Message-ID: <sashiko-outbox-289647@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/6] platform/lenovo: Move Lenovo platform drivers out
 of drivers/platform/x86
Reply-To: sashiko-reviews@lists.linux.dev
To: "Peter Favrholdt" <linux@how.dk>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
References: <20261227-lenovo-arm64-83sr-v1-0-8e873b6646fc@how.dk>
 <20261227-lenovo-arm64-83sr-v1-1-8e873b6646fc@how.dk>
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
Date: Sun, 27 Dec 2026 15:32:19 +0000

Sashiko has finished reviewing this 6-patch series:

- Patch 4: no issues found.
- Patch 1 ("platform/lenovo: Move Lenovo platform drivers out of..."): 3
  potential issues (2 High, 1 Medium)
- Patch 2 ("platform/lenovo: ideapad-laptop: Add support for IDE..."): 3
  potential issues (1 High, 2 Low)
- Patch 3 ("platform/lenovo: wmi-other: Add IDEA4003 to battery..."): 1
  potential issue (1 Medium)
- Patch 5 ("platform/lenovo: wmi-gamezone: Probe thermal mode wh..."): 2
  potential issues (1 Medium, 1 Low)
- Patch 6 ("platform/lenovo: ideapad-laptop: Support WMI keyboar..."): 4
  potential issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1-3, 5,
and 6.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-lenovo-arm=
64-83sr-v1-1-8e873b6646fc@how.dk
